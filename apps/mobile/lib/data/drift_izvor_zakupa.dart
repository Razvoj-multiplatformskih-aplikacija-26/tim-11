import 'dart:convert';
import 'dart:math';

import 'package:api_contract/api_contract.dart';
import 'package:api_mapping/api_mapping.dart';
import 'package:domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:stream_transform/stream_transform.dart';

import 'lokalna_baza/lokalna_baza.dart';

final class DriftIzvorZakupa implements IzvorZakupa {
  DriftIzvorZakupa({
    required this.baza,
    required this.server,
    required this.korisnikId,
    this.sada = DateTime.now,
  });

  final LokalnaBaza baza;
  final ZakupRepository server;
  final String? Function() korisnikId;
  final DateTime Function() sada;

  @override
  Stream<SnimakZakupa?> posmatraj() {
    final osvezavanje = (baza.select(
      baza.osvezavanja,
    )..where((o) => o.id.equals(1))).watchSingleOrNull();

    final zakupi = (baza.select(
      baza.sacuvaniZakupi,
    )..orderBy([(z) => OrderingTerm.desc(z.datumOd)])).watch();

    final red = (baza.select(
      baza.redOperacija,
    )..orderBy([(o) => OrderingTerm.asc(o.id)])).watch();

    final zakupiIRed = zakupi.combineLatest(
      red,
      (redovi, operacije) => (redovi: redovi, operacije: operacije),
    );

    return osvezavanje.combineLatest(zakupiIRed, (osvezeno, podaci) {
      if (osvezeno == null) return null;

      final ja = korisnikId();

      return SnimakZakupa(
        zakupi: [for (final r in podaci.redovi) _uZakup(r)],
        osvezenoU: osvezeno.osvezenoU,
        cekaju: {
          for (final o in podaci.operacije)
            if (o.korisnikId == ja && o.odbijanje == null) ZakupId(o.zakupId),
        },
        odbijene: [
          for (final o in podaci.operacije)
            if (o.korisnikId == ja && o.odbijanje != null)
              OdbijenaOperacija(
                zakupId: ZakupId(o.zakupId),
                razlog: o.odbijanje!,
              ),
        ],
      );
    });
  }

  static Zakup _uZakup(SacuvaniZakupiData red) => zakupIzApi(
    ZakupDto.fromJson(jsonDecode(red.ugovor) as Map<String, Object?>),
  );

  @override
  Future<Rezultat<DateTime>> osvezi() async {
    await posaljiRed();
    final odgovor = await server.preuzmiSveZakupe();

    switch (odgovor) {
      case Neuspeh(:final greska):
        return Neuspeh(greska);

      case Uspeh(vrednost: final zakupi):
        final vreme = sada();

        await baza.transaction(() async {
          await baza.delete(baza.sacuvaniZakupi).go();

          await baza.batch((batch) {
            batch.insertAll(baza.sacuvaniZakupi, [
              for (final dto in zakupi.map(zakupZaApi))
                SacuvaniZakupiCompanion.insert(
                  id: dto.id,
                  datumOd: dto.datumOd,
                  ugovor: jsonEncode(dto.toJson()),
                ),
            ]);
          });

          await baza
              .into(baza.osvezavanja)
              .insertOnConflictUpdate(
                OsvezavanjaCompanion.insert(
                  id: const Value(1),
                  osvezenoU: vreme,
                ),
              );
        });

        return Uspeh(vreme);
    }
  }

  @override
  Future<Rezultat<Zakup>> plati(ZakupId id) =>
      _izvrsi(server.promeniStatusZakupa(id: id, noviZakup: const Placen()));

  @override
  Future<Rezultat<Zakup>> otkazi(ZakupId id) async {
    final ja = korisnikId();
    if (ja == null) {
      return const Neuspeh(ServerskaGreska('potrebna_prijava'));
    }

    final sacuvan = await (baza.select(
      baza.sacuvaniZakupi,
    )..where((z) => z.id.equals(id.value))).getSingleOrNull();

    if (sacuvan == null) {
      return const Neuspeh(ServerskaGreska('zakup_nije_pronadjen'));
    }

    await baza.transaction(() async {
      final vecCeka =
          await (baza.select(baza.redOperacija)..where(
                (o) =>
                    o.korisnikId.equals(ja) &
                    o.zakupId.equals(id.value) &
                    o.akcija.equals('otkazi') &
                    o.odbijanje.isNull(),
              ))
              .getSingleOrNull();

      if (vecCeka != null) return;

      await baza
          .into(baza.redOperacija)
          .insert(
            RedOperacijaCompanion.insert(
              kljuc: _noviKljuc(),
              korisnikId: ja,
              zakupId: id.value,
              akcija: 'otkazi',
              napravljenoU: sada(),
            ),
          );
    });

    await posaljiRed();

    final posle = await (baza.select(
      baza.sacuvaniZakupi,
    )..where((z) => z.id.equals(id.value))).getSingleOrNull();

    return Uspeh(_uZakup(posle ?? sacuvan));
  }

  @override
  Future<void> obrisiSve() => baza.transaction(() async {
    await baza.delete(baza.sacuvaniZakupi).go();
    await baza.delete(baza.osvezavanja).go();
  });

  @override
  Future<void> potvrdiOdbijanje(ZakupId id) async {
    final ja = korisnikId();
    if (ja == null) return;

    await (baza.delete(baza.redOperacija)..where(
          (o) =>
              o.korisnikId.equals(ja) &
              o.zakupId.equals(id.value) &
              o.odbijanje.isNotNull(),
        ))
        .go();
  }

  Future<Rezultat<Zakup>> _izvrsi(Future<Rezultat<Zakup>> poziv) async {
    final rezultat = await poziv;

    if (rezultat case Uspeh(:final vrednost)) {
      await _sacuvaj(vrednost);
    }

    return rezultat;
  }

  Future<void> _sacuvaj(Zakup zakup) {
    final dto = zakupZaApi(zakup);

    return baza
        .into(baza.sacuvaniZakupi)
        .insertOnConflictUpdate(
          SacuvaniZakupiCompanion.insert(
            id: dto.id,
            datumOd: dto.datumOd,
            ugovor: jsonEncode(dto.toJson()),
          ),
        );
  }

  bool _saljem = false;

  Future<void> posaljiRed() async {
    if (_saljem) return;
    _saljem = true;

    try {
      while (true) {
        final ja = korisnikId();
        if (ja == null) return;

        final operacija =
            await (baza.select(baza.redOperacija)
                  ..where((o) => o.korisnikId.equals(ja) & o.odbijanje.isNull())
                  ..orderBy([(o) => OrderingTerm.asc(o.id)])
                  ..limit(1))
                .getSingleOrNull();

        if (operacija == null) return;

        final rezultat = await server.otkaziZakup(
          ZakupId(operacija.zakupId),
          kljuc: operacija.kljuc,
        );

        switch (rezultat) {
          case Uspeh(:final vrednost):
            await baza.transaction(() async {
              await _sacuvaj(vrednost);
              await (baza.delete(
                baza.redOperacija,
              )..where((o) => o.id.equals(operacija.id))).go();
            });

          case Neuspeh(greska: ServerskaGreska(:final kod))
              when _pokusajKasnije.contains(kod):
            return;

          case Neuspeh(:final greska):
            await (baza.update(
              baza.redOperacija,
            )..where((o) => o.id.equals(operacija.id))).write(
              RedOperacijaCompanion(
                odbijanje: Value(
                  greska is ServerskaGreska ? greska.kod : 'odbijeno',
                ),
              ),
            );
        }
      }
    } finally {
      _saljem = false;
    }
  }

  static const _pokusajKasnije = {
    'server_nedostupan',
    'kljuc_u_upotrebi',
    'neispravan_odgovor_servera',
    'potrebna_prijava',
  };

  static final _slucajno = Random.secure();

  static String _noviKljuc() => [
    for (var i = 0; i < 16; i++)
      _slucajno.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}
