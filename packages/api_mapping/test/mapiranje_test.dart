import 'dart:convert';

import 'package:api_contract/api_contract.dart';
import 'package:api_mapping/api_mapping.dart';
import 'package:domain/domain.dart';
import 'package:test/test.dart';

const _predmet = Predmet(
  id: PredmetId('p-1'),
  naziv: 'Lady Dior torba',
  brend: 'Dior',
  kategorija: Kategorija.torba,
  cenaPoDanu: 45,
  depozit: 800,
  opis: 'Bela jagnjeća koža.',
  vlasnik: 'Ana N.',
);

Zakup _zakup(StatusZakupa status) => Zakup(
  id: const ZakupId('z-1'),
  predmet: _predmet,
  period: PeriodZakupa.izBaze(
    od: DateTime.utc(2027, 1, 2),
    doDatuma: DateTime.utc(2027, 1, 4),
  ),
  status: status,
);

/// Isti put kao na telefonu: zakup → JSON tekst u bazi → nazad u zakup.
String _json(Zakup zakup) => jsonEncode(zakupZaApi(zakup).toJson());

Zakup _izJsona(String tekst) =>
    zakupIzApi(ZakupDto.fromJson(jsonDecode(tekst) as Map<String, Object?>));

void main() {
  group('zakup preživi put do JSON-a i nazad', () {
    final statusi = <StatusZakupa>[
      const Zahtev(),
      const Odobren(),
      const Odbijen(razlog: 'Torba je na popravci.'),
      Otkazan(otkazanoU: DateTime.utc(2026, 12, 23, 10), besplatno: true),
    ];

    for (final status in statusi) {
      test('${status.runtimeType}', () {
        final tekst = _json(_zakup(status));
        final posle = _izJsona(tekst);

        expect(_json(posle), tekst);
        expect(posle.status.runtimeType, status.runtimeType);
        expect(posle.istorija.length, _zakup(status).istorija.length);
      });
    }
  });

  group('akcije zakupa', () {
    for (final akcija in AkcijaZakupa.values) {
      test('${akcija.name} ide tamo i nazad', () {
        expect(akcijaZakupaIzApi(akcijaZakupaZaApi(akcija)), akcija);
      });
    }

    test('nepoznata akcija se odbija', () {
      expect(
        () => akcijaZakupaIzApi(const AkcijaZakupaZahtev(akcija: 'obrisi')),
        throwsFormatException,
      );
    });
  });

  test('sukob postaje 409 nedozvoljen_prelaz, a klijent dobija taj kod', () {
    final odgovor = greskaAkcijeZakupaZaApi(
      NedozvoljenPrelaz(
        od: const Odbijen(razlog: 'Torba je na popravci.'),
        ka: Otkazan(otkazanoU: DateTime.utc(2026, 12, 23), besplatno: true),
      ),
    );

    expect(odgovor.httpStatus, 409);
    expect(odgovor.greska.kod, 'nedozvoljen_prelaz');
    expect(
      greskaIzApi(odgovor.greska),
      isA<ServerskaGreska>().having((g) => g.kod, 'kod', 'nedozvoljen_prelaz'),
    );
  });
}
