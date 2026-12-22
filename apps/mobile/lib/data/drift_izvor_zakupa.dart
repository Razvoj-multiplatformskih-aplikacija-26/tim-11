import 'dart:convert';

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
    this.sada = DateTime.now,
  });

  final LokalnaBaza baza;
  final ZakupRepository server;
  final DateTime Function() sada;

  @override
  Stream<SnimakZakupa?> posmatraj() {
    final osvezavanje = (baza.select(baza.osvezavanja)
      ..where((o) => o.id.equals(1)))
        .watchSingleOrNull();

    final zakupi = (baza.select(baza.sacuvaniZakupi)
      ..orderBy([(z) => OrderingTerm.desc(z.datumOd)]))
        .watch();

    return osvezavanje.combineLatest(
      zakupi,
          (osvezeno, redovi) => osvezeno == null
          ? null
          : SnimakZakupa(
        zakupi: [for (final red in redovi) _uZakup(red)],
        osvezenoU: osvezeno.osvezenoU,
      ),
    );
  }

  static Zakup _uZakup(SacuvaniZakupiData red) => zakupIzApi(
    ZakupDto.fromJson(jsonDecode(red.ugovor) as Map<String, Object?>),
  );

  @override
  Future<Rezultat<DateTime>> osvezi() async {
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
  Future<Rezultat<Zakup>> plati(ZakupId id) => _izvrsi(
    server.promeniStatusZakupa(id: id, noviZakup: const Placen()),
  );

  @override
  Future<Rezultat<Zakup>> otkazi(ZakupId id) =>
      _izvrsi(server.otkaziZakup(id));

  @override
  Future<void> obrisiSve() => baza.transaction(() async {
    await baza.delete(baza.sacuvaniZakupi).go();
    await baza.delete(baza.osvezavanja).go();
  });

  Future<Rezultat<Zakup>> _izvrsi(Future<Rezultat<Zakup>> poziv) async {
    final rezultat = await poziv;

    if (rezultat case Uspeh(:final vrednost)) {
      final dto = zakupZaApi(vrednost);

      await baza
          .into(baza.sacuvaniZakupi)
          .insertOnConflictUpdate(
        SacuvaniZakupiCompanion.insert(
          id: dto.id,
          datumOd: dto.datumOd,
          ugovor: jsonEncode(dto.toJson()),
        ),
      );
    }

    return rezultat;
  }

}