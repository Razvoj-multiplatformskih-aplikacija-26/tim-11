import 'package:api_client/api_client.dart';
import 'package:api_contract/api_contract.dart';
import 'package:session_storage/session_storage.dart';

import 'dart:convert';

final class MobilnaSesija {
  MobilnaSesija(this._api, this._skladiste);

  final RentApi _api;
  final SkladisteSesije _skladiste;

  PrijavaOdgovor? _sesija;

  String? get token {
    final sesija = _sesija;
    if (sesija == null) return null;

    final isticeU = DateTime.tryParse(sesija.isticeU);

    if (isticeU == null || !isticeU.isAfter(DateTime.now())) {
      return null;
    }

    return sesija.token;
  }

  String? get korisnikId {
    final token = _sesija?.token;
    if (token == null) return null;

    final delovi = token.split('.');
    if (delovi.length != 3) return null;

    try {
      final telo = utf8.decode(
        base64Url.decode(base64Url.normalize(delovi[1])),
      );

      if (jsonDecode(telo) case {'sub': final String id}) {
        return id;
      }
    } on FormatException {
      return null;
    }

    return null;
  }

  Future<void> obnovi() async {
    try {
      final sacuvana = await _skladiste.ucitaj();

      if (sacuvana?.uloga == 'zakupac') {
        _sesija = sacuvana;
      }
    } on Exception {
      _sesija = null;
    }
  }

  Future<void> prijaviSe({
    required String email,
    required String lozinka,
  }) async {
    final sesija = await _api.prijaviSe(
      PrijavaZahtev(email: email, lozinka: lozinka, aplikacija: 'mobile'),
    );

    if (sesija.token == null) {
      throw const ApiIzuzetak(ApiGreska(kod: 'neispravan_odgovor_servera'));
    }

    try {
      await _skladiste.sacuvaj(sesija);
    } on Exception {
      throw const ApiIzuzetak(ApiGreska(kod: 'sesija_nije_sacuvana'));
    }

    _sesija = sesija;
  }

  Future<bool> odjaviSe() async {
    final token = _sesija?.token;
    if (token == null) return true;

    var serverPotvrdio = true;

    try {
      await _api.odjaviSe(token: token);
    } on ApiIzuzetak {
      serverPotvrdio = false;
    }

    await zaboraviToken(token);
    return serverPotvrdio;
  }

  Future<void> zaboraviToken(String odbijeniToken) async {
    if (_sesija?.token != odbijeniToken) return;

    _sesija = null;
    await _skladiste.obrisi();
  }
}
