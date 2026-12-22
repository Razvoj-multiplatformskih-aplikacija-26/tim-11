import 'dart:convert';

import 'package:api_contract/api_contract.dart';
import 'package:postgres/postgres.dart';
import 'package:relic/relic.dart';

import 'zakup_handler.dart' show ProcitajSesiju;

final class KljuceviOperacija {
  const KljuceviOperacija(
    this._baza, {
    required this.procitajSesiju,
    this.pamtiSe = const Duration(hours: 24),
  });

  final Connection _baza;
  final ProcitajSesiju procitajSesiju;
  final Duration pamtiSe;

  Handler jednom(Handler obrada) => (request) async {
    final kljuc = request.headers[zaglavljeKljucaOperacije]?.firstOrNull;
    if (kljuc == null) return obrada(request);

    if (kljuc.isEmpty || kljuc.length > 255) {
      return _greska(400, kodNeispravanKljuc);
    }

    final korisnik = await procitajSesiju(request);
    if (korisnik == null) return obrada(request);

    final telo = await request.readAsString();
    final zahtev = '${request.method.value} ${request.url.path}\n$telo';

    await _obrisiStare();

    if (!await _zauzmi(korisnik.id, kljuc, zahtev)) {
      return _ranijiOdgovor(korisnik.id, kljuc, zahtev);
    }

    try {
      final odgovor = await obrada(
        request.copyWith(
          body: Body.fromString(telo, mimeType: request.mimeType),
        ),
      );

      if (odgovor is! Response) {
        await _zaboravi(korisnik.id, kljuc);
        return odgovor;
      }

      final tekst = await odgovor.readAsString();

      if (odgovor.statusCode >= 500) {
        await _zaboravi(korisnik.id, kljuc);
      } else {
        await _sacuvaj(korisnik.id, kljuc, odgovor.statusCode, tekst);
      }

      return odgovor.copyWith(
        body: Body.fromString(tekst, mimeType: odgovor.mimeType),
      );
    } catch (_) {
      await _zaboravi(korisnik.id, kljuc);
      rethrow;
    }
  };
  Future<bool> _zauzmi(String korisnik, String kljuc, String zahtev) async {
    final rezultat = await _baza.execute(
      Sql.named('''
        INSERT INTO kljucevi_operacija (korisnik_id, kljuc, otisak)
        VALUES (
          @korisnik,
          @kljuc,
          encode(digest(CAST(@zahtev AS text), 'sha256'), 'hex')
        )
        ON CONFLICT (korisnik_id, kljuc) DO NOTHING
      '''),
      parameters: {'korisnik': korisnik, 'kljuc': kljuc, 'zahtev': zahtev},
    );

    return rezultat.affectedRows == 1;
  }

  Future<Response> _ranijiOdgovor(
    String korisnik,
    String kljuc,
    String zahtev,
  ) async {
    final redovi = await _baza.execute(
      Sql.named('''
        SELECT
          otisak = encode(digest(CAST(@zahtev AS text), 'sha256'), 'hex'),
          status,
          telo
        FROM kljucevi_operacija
        WHERE korisnik_id = @korisnik AND kljuc = @kljuc
      '''),
      parameters: {'korisnik': korisnik, 'kljuc': kljuc, 'zahtev': zahtev},
    );

    if (redovi.isEmpty) return _greska(409, kodKljucUUpotrebi);

    final [istiZahtev, status, telo] = redovi.single;

    if (istiZahtev != true) return _greska(422, kodKljucIskoriscen);

    if (status is! int || telo is! String) {
      return _greska(409, kodKljucUUpotrebi);
    }

    return Response(
      status,
      body: Body.fromString(telo, mimeType: MimeType.json),
      headers: Headers.build(
        (headers) => headers[zaglavljePonovljenogOdgovora] = ['true'],
      ),
    );
  }

  Future<void> _sacuvaj(
    String korisnik,
    String kljuc,
    int status,
    String telo,
  ) => _baza.execute(
    Sql.named('''
      UPDATE kljucevi_operacija
      SET status = @status, telo = @telo
      WHERE korisnik_id = @korisnik AND kljuc = @kljuc
    '''),
    parameters: {
      'korisnik': korisnik,
      'kljuc': kljuc,
      'status': status,
      'telo': telo,
    },
  );

  Future<void> _zaboravi(String korisnik, String kljuc) => _baza.execute(
    Sql.named('''
      DELETE FROM kljucevi_operacija
      WHERE korisnik_id = @korisnik AND kljuc = @kljuc
    '''),
    parameters: {'korisnik': korisnik, 'kljuc': kljuc},
  );

  Future<void> _obrisiStare() => _baza.execute(
    Sql.named('''
      DELETE FROM kljucevi_operacija
      WHERE napravljen_u < now() - make_interval(secs => @sekunde)
    '''),
    parameters: {'sekunde': pamtiSe.inSeconds},
  );
}

Response _greska(int status, String kod) => Response(
  status,
  body: Body.fromString(
    jsonEncode(ApiGreska(kod: kod).toJson()),
    mimeType: MimeType.json,
  ),
);
