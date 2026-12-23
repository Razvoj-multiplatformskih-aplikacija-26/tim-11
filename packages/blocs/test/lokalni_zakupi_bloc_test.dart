import 'dart:async';

import 'package:blocs/blocs.dart';
import 'package:domain/domain.dart';
import 'package:test/test.dart';

final class _LazniIzvor implements IzvorZakupa{

  final _baza =StreamController<SnimakZakupa?>();

  Rezultat<DateTime> odgovor =Uspeh(DateTime.utc(2026,12,18,10));

  int brojOsvezavanja= 0;

  void bazaEmituje(SnimakZakupa? snimak) => _baza.add(snimak);

  @override
  Stream<SnimakZakupa?> posmatraj() => _baza.stream;

  @override
  Future<void> obrisiSve() async => bazaEmituje(null);

  @override
  Future<void> potvrdiOdbijanje(ZakupId id) async {}

  @override
  Future<Rezultat<DateTime>> osvezi() async{
    brojOsvezavanja++;
    return odgovor;
  }


  @override
  Future<Rezultat<Zakup>> plati(ZakupId id) => throw UnimplementedError();

  @override
  Future<Rezultat<Zakup>> otkazi(ZakupId id) => throw UnimplementedError();
}

final _snimak = SnimakZakupa(
  zakupi: [
    Zakup(
      id: ZakupId('z-1'),
      predmet: Predmet(
        id: PredmetId('p-1'),
        naziv: 'Lady Dior torba',
        brend: 'Dior',
        kategorija: Kategorija.torba,
        cenaPoDanu: 45,
        depozit: 800,
        opis: '',
        vlasnik: 'Ana N.',
      ),
      period: PeriodZakupa.izBaze(
        od: DateTime.utc(2026, 12, 20),
        doDatuma: DateTime.utc(2026, 12, 22),
      ),
    ),
  ],
  osvezenoU: DateTime.utc(2026, 12, 17, 9),
);

void main() {
  late _LazniIzvor izvor;
  late LokalniZakupiBloc bloc;

  setUp(() {
    izvor = _LazniIzvor();
    bloc = LokalniZakupiBloc(izvor: izvor);
  });

  tearDown(() => bloc.close());

  test('po pokretanju prikazuje ono što je u bazi i traži osvežavanje', () async {
    bloc.add(const ZapocetoSlusanje());
    izvor.bazaEmituje(_snimak);

    final stanje = await bloc.stream.firstWhere(
          (s) => s.procitano && s.veza == StanjeVeze.povezan,
    );

    expect(stanje.snimak, _snimak);
    expect(stanje.greska, isNull);
    expect(izvor.brojOsvezavanja, 1);
  });

  test('bez veze ostaju poslednji podaci, uz razlog', () async {
    izvor.odgovor = const Neuspeh(ServerskaGreska('server_nedostupan'));

    bloc.add(const ZapocetoSlusanje());
    izvor.bazaEmituje(_snimak);

    final stanje = await bloc.stream.firstWhere(
          (s) => s.procitano && s.veza == StanjeVeze.bezVeze,
    );

    expect(stanje.snimak, _snimak);
    expect(
      stanje.greska,
      isA<ServerskaGreska>().having((g) => g.kod, 'kod', 'server_nedostupan'),
    );
  });

  test('odbijanje servera nije isto što i nedostatak veze', () async {
    izvor.odgovor = const Neuspeh(ServerskaGreska('potrebna_prijava'));

    bloc.add(const ZapocetoSlusanje());
    izvor.bazaEmituje(_snimak);

    final stanje = await bloc.stream.firstWhere(
          (s) => s.procitano && s.greska != null,
    );

    expect(stanje.veza, StanjeVeze.povezan);
    expect(stanje.snimak, _snimak);
  });

  test('uspešno osvežavanje briše staru grešku', () async {
    izvor.odgovor = const Neuspeh(ServerskaGreska('server_nedostupan'));

    bloc.add(const ZapocetoSlusanje());
    izvor.bazaEmituje(_snimak);
    await bloc.stream.firstWhere((s) => s.veza == StanjeVeze.bezVeze);

    izvor.odgovor = Uspeh(DateTime.utc(2026, 12, 18, 11));
    bloc.add(const OsvezavanjeZakupaZatrazeno());

    final stanje = await bloc.stream.firstWhere(
          (s) => s.veza == StanjeVeze.povezan,
    );

    expect(stanje.greska, isNull);
    expect(izvor.brojOsvezavanja, 2);
  });

  test('bez podataka na uređaju i bez veze nema šta da se prikaže', () async {
    izvor.odgovor = const Neuspeh(ServerskaGreska('server_nedostupan'));

    bloc.add(const ZapocetoSlusanje());
    izvor.bazaEmituje(null);

    final stanje = await bloc.stream.firstWhere(
          (s) => s.procitano && s.veza == StanjeVeze.bezVeze,
    );

    expect(stanje.snimak, isNull);
    expect(stanje.greska, isNotNull);
  });
}