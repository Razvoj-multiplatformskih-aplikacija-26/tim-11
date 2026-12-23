import 'dart:convert';
import 'dart:io';

import 'package:api_contract/api_contract.dart';
import 'package:domain/domain.dart';
import 'package:postgres/postgres.dart';
import 'package:rent_a_luxury_server/src/zakup_store.dart';

import 'provera_zakupa.dart' show otvoriBazu;

final _server = Uri.parse('http://localhost:8080');

Future<void> main() async {
  final baza = await otvoriBazu();

  final redovi = await baza.execute('''
    INSERT INTO predmeti
      (id, naziv, brend, kategorija, cena_po_danu, depozit, opis, vlasnik)
    VALUES (
      'test-' || gen_random_uuid()::text,
      'Probni predmet', 'Demo', 'torba', 45, 800, 'Provera ključa', 'Demo'
    )
    RETURNING id
  ''');
  final predmetId = redovi.single[0] as String;
  final kljuc = 'provera-${DateTime.now().microsecondsSinceEpoch}';

  try {
    final zakupac = await _prijava('zakupac1@demo.test');
    final osoblje = await _prijava('osoblje@demo.test');

    final a = await _noviZakup(baza, predmetId, pomak: 0);
    final prvi = await _otkazi(a, zakupac, kljuc: kljuc);
    final drugi = await _otkazi(a, zakupac, kljuc: kljuc);

    _ocekuj(
      prvi.status == 200 && drugi.status == 200,
      'isti ključ dvaput: oba odgovora su 200',
    );
    _ocekuj(
      drugi.ponovljen == 'true',
      'drugi odgovor ima zaglavlje Idempotent-Replayed: true',
    );
    _ocekuj(
      jsonEncode(prvi.telo) == jsonEncode(drugi.telo),
      'drugi odgovor je isti kao prvi (sačuvan odgovor)',
    );

    final kljucevi = await baza.execute(
      Sql.named('SELECT count(*) FROM kljucevi_operacija WHERE kljuc = @k'),
      parameters: {'k': kljuc},
    );
    _ocekuj(
      kljucevi.single[0] == 1,
      'ključ je zapamćen tačno jednom',
    );

    final treci = await _otkazi(a, zakupac);
    final istorija = treci.telo['istorija'] as List<Object?>?;
    _ocekuj(
      treci.status == 200 && istorija?.length == 2,
      'ponovljeno otkazivanje je uspeh, a zakup je otkazan tačno jednom',
    );

    final cetvrti = await _posalji(
      akcijaZakupaPutanja(a),
      {'akcija': 'plati'},
      token: zakupac,
      kljuc: kljuc,
    );
    _ocekuj(
      cetvrti.status == 422 && cetvrti.telo['kod'] == kodKljucIskoriscen,
      'isti ključ sa drugim telom daje 422 kljuc_iskoriscen',
    );

    final b = await _noviZakup(baza, predmetId, pomak: 1);
    final odbij = await _posalji(
      akcijaZakupaPutanja(b),
      {'akcija': 'odbij', 'razlog': 'Provera sukoba'},
      token: osoblje,
    );
    final kasno = await _otkazi(b, zakupac, kljuc: '$kljuc-b');

    _ocekuj(odbij.status == 200, 'osoblje je prvo odbilo zahtev');
    _ocekuj(
      kasno.status == 409 && kasno.telo['kod'] == 'nedozvoljen_prelaz',
      'otkazivanje koje stigne posle odbijanja daje 409 nedozvoljen_prelaz',
    );

    final status = await baza.execute(
      Sql.named('SELECT status FROM zakupi WHERE id = @id'),
      parameters: {'id': b},
    );
    _ocekuj(
      status.single[0] == 'odbijen',
      'važi prva izmena: zakup je ostao odbijen',
    );
  } finally {
    await baza.runTx((t) async {
      await t.execute(
        Sql.named('DELETE FROM kljucevi_operacija WHERE kljuc LIKE @k'),
        parameters: {'k': '$kljuc%'},
      );
      await t.execute(
        Sql.named('DELETE FROM zakupi WHERE predmet_id = @id'),
        parameters: {'id': predmetId},
      );
      await t.execute(
        Sql.named('DELETE FROM predmeti WHERE id = @id'),
        parameters: {'id': predmetId},
      );
    });
    await baza.close();
  }
}

void _ocekuj(bool uslov, String opis) {
  if (!uslov) throw StateError('NIJE PROŠLO: $opis');
  stdout.writeln('PROŠLO: $opis');
}

Future<String> _noviZakup(
    Connection baza,
    String predmetId, {
      required int pomak,
    }) async {
  final danas = samoDatum(DateTime.now());
  final datum = danas.add(Duration(days: 10 + pomak * 2));

  final rezultat = await ZakupStore(baza).napraviZakup(
    unos: (predmetId: PredmetId(predmetId), datumOd: datum, datumDo: datum),
    zakupacId: 'u-1',
    danas: danas,
  );

  if (rezultat case Uspeh(:final vrednost)) return vrednost.value;
  throw StateError('Probni zakup nije napravljen: $rezultat');
}

Future<String> _prijava(String email) async {
  final odgovor = await _posalji(putanjaPrijave, {
    'email': email,
    'lozinka': 'RentDemo2026!',
    'aplikacija': email.startsWith('osoblje') ? 'backoffice' : 'mobile',
  });

  if (odgovor.telo['token'] case final String token) return token;
  throw StateError('Prijava nije uspela za $email: ${odgovor.status}');
}

Future<_Odgovor> _otkazi(String id, String token, {String? kljuc}) =>
    _posalji(
      akcijaZakupaPutanja(id),
      {'akcija': 'otkazi'},
      token: token,
      kljuc: kljuc,
    );

typedef _Odgovor = ({int status, Map<String, Object?> telo, String? ponovljen});

Future<_Odgovor> _posalji(
    String putanja,
    Map<String, Object?> telo, {
      String? token,
      String? kljuc,
    }) async {
  final klijent = HttpClient();

  try {
    final zahtev = await klijent.postUrl(_server.resolve(putanja));
    zahtev.headers.contentType = ContentType.json;
    if (token != null) zahtev.headers.set('Authorization', 'Bearer $token');
    if (kljuc != null) zahtev.headers.set(zaglavljeKljucaOperacije, kljuc);
    zahtev.write(jsonEncode(telo));

    final odgovor = await zahtev.close();
    final tekst = await utf8.decodeStream(odgovor);

    return (
    status: odgovor.statusCode,
    telo: jsonDecode(tekst) as Map<String, Object?>,
    ponovljen: odgovor.headers.value(zaglavljePonovljenogOdgovora),
    );
  } finally {
    klijent.close();
  }
}