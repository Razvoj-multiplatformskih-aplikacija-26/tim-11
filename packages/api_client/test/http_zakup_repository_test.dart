import 'dart:convert';

import 'package:api_client/api_client.dart';
import 'package:api_contract/api_contract.dart';
import 'package:api_mapping/api_mapping.dart';
import 'package:domain/domain.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

final _otkazan = Zakup(
  id: const ZakupId('z-1'),
  predmet: const Predmet(
    id: PredmetId('p-1'),
    naziv: 'Lady Dior torba',
    brend: 'Dior',
    kategorija: Kategorija.torba,
    cenaPoDanu: 45,
    depozit: 800,
    opis: 'Bela jagnjeća koža.',
    vlasnik: 'Ana N.',
  ),
  period: PeriodZakupa.izBaze(
    od: DateTime.utc(2027, 1, 2),
    doDatuma: DateTime.utc(2027, 1, 4),
  ),
  status: Otkazan(otkazanoU: DateTime.utc(2026, 12, 23, 10), besplatno: true),
);

/// Repozitorijum čiji "server" je funkcija iz testa.
HttpZakupRepository _repozitorijum(
  MockClientHandler server, {
  Duration rok = const Duration(seconds: 8),
}) => HttpZakupRepository(
  api: RentApi(
    adresaServera: Uri.parse('http://server.test'),
    rok: rok,
    klijent: MockClient(server),
  ),
  procitajToken: () => 'token-zakupca',
);

http.Response _json(int status, Map<String, Object?> telo) => http.Response(
  jsonEncode(telo),
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

void main() {
  test('ključ operacije ide u zaglavlje Idempotency-Key', () async {
    http.Request? poslato;
    final repozitorijum = _repozitorijum((zahtev) async {
      poslato = zahtev;
      return _json(200, zakupZaApi(_otkazan).toJson());
    });

    final rezultat = await repozitorijum.otkaziZakup(
      const ZakupId('z-1'),
      kljuc: 'k-1',
    );

    expect(rezultat, isA<Uspeh<Zakup>>());
    expect(poslato!.url.path, '/zakupi/z-1/akcije');
    expect(poslato!.headers[zaglavljeKljucaOperacije], 'k-1');
    expect(jsonDecode(poslato!.body), {'akcija': 'otkazi'});
  });

  test('bez ključa nema ni zaglavlja', () async {
    http.Request? poslato;
    final repozitorijum = _repozitorijum((zahtev) async {
      poslato = zahtev;
      return _json(200, zakupZaApi(_otkazan).toJson());
    });

    await repozitorijum.otkaziZakup(const ZakupId('z-1'));

    expect(poslato!.headers.containsKey(zaglavljeKljucaOperacije), isFalse);
  });

  test('sukob (409) postaje Neuspeh sa kodom, a ne izuzetak', () async {
    final repozitorijum = _repozitorijum(
      (_) async =>
          _json(409, const ApiGreska(kod: 'nedozvoljen_prelaz').toJson()),
    );

    final rezultat = await repozitorijum.otkaziZakup(
      const ZakupId('z-1'),
      kljuc: 'k-1',
    );

    expect(
      rezultat,
      isA<Neuspeh<Zakup>>().having(
        (n) => n.greska,
        'greska',
        isA<ServerskaGreska>().having(
          (g) => g.kod,
          'kod',
          'nedozvoljen_prelaz',
        ),
      ),
    );
  });

  test('prekinuta veza je server_nedostupan', () async {
    final repozitorijum = _repozitorijum(
      (_) async => throw http.ClientException('veza je pukla'),
    );

    final rezultat = await repozitorijum.otkaziZakup(const ZakupId('z-1'));

    expect(
      (rezultat as Neuspeh<Zakup>).greska,
      isA<ServerskaGreska>().having((g) => g.kod, 'kod', 'server_nedostupan'),
    );
  });

  test('server koji ne odgovori na vreme je server_nedostupan', () async {
    final repozitorijum = _repozitorijum((_) async {
      await Future<void>.delayed(const Duration(seconds: 1));
      return _json(200, zakupZaApi(_otkazan).toJson());
    }, rok: const Duration(milliseconds: 50));

    final rezultat = await repozitorijum.otkaziZakup(const ZakupId('z-1'));

    expect(
      (rezultat as Neuspeh<Zakup>).greska,
      isA<ServerskaGreska>().having((g) => g.kod, 'kod', 'server_nedostupan'),
    );
  });
}
