import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nivo_baterije/nivo_baterije.dart';
import 'package:nivo_baterije/src/baterija_api.g.dart';

const _kanal = 'dev.flutter.pigeon.nivo_baterije.BaterijaApi.procitaj';

/// Umesto Kotlina, na kanalu odgovara test.
void _androidOdgovara(BaterijaPoruka? odgovor) {
  final glasnik =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const kodek = BaterijaApi.pigeonChannelCodec;

  glasnik.setMockMessageHandler(
    _kanal,
    (_) async => kodek.encodeMessage([odgovor]),
  );
  addTearDown(() => glasnik.setMockMessageHandler(_kanal, null));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('procenat i punjač stižu preko kanala kao domensko stanje', () async {
    _androidOdgovara(BaterijaPoruka(procenat: 10, puniSe: false));

    final stanje = await KanalBaterija().procitaj();

    expect(
      (stanje?.procenat, stanje?.puniSe, stanje?.stedi),
      (10, false, true),
    );
  });

  test('priključen punjač: nema štednje ni na slaboj bateriji', () async {
    _androidOdgovara(BaterijaPoruka(procenat: 5, puniSe: true));

    final stanje = await KanalBaterija().procitaj();

    expect(stanje?.stedi, isFalse);
  });

  test('Android koji ne zna stanje vraća null', () async {
    _androidOdgovara(null);

    expect(await KanalBaterija().procitaj(), isNull);
  });

  test('platforma bez implementacije registruje nepoznatu bateriju', () async {
    NepoznataBaterija.registerWith();
    addTearDown(() => PlatformaBaterije.instanca = KanalBaterija());

    expect(PlatformaBaterije.instanca, isA<NepoznataBaterija>());
    expect(await PlatformaBaterije.instanca.procitaj(), isNull);
  });

  test('kanal bez primaoca glasno puca, a ne izmišlja odgovor', () async {
    await expectLater(
      KanalBaterija().procitaj(),
      throwsA(isA<PlatformException>()),
    );
  });
}
