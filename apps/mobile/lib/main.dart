import 'package:api_client/api_client.dart';
import 'package:blocs/blocs.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nivo_baterije/nivo_baterije.dart';

import 'data/bezbedno_skladistenje_sesije.dart';
import 'data/katalog_repository.dart';
import 'data/mobilna_sesija.dart';
import 'router.dart';

import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'data/drift_izvor_zakupa.dart';
import 'data/lokalna_baza/lokalna_baza.dart';


void main() => runApp(const RentALuxuryApp());

class RentALuxuryApp extends StatefulWidget {
  const RentALuxuryApp({super.key});

  @override
  State<RentALuxuryApp> createState() => _RentALuxuryAppState();
}

class _RentALuxuryAppState extends State<RentALuxuryApp> {
  final _api = RentApi(
    adresaServera: Uri.parse(
      const String.fromEnvironment(
        'API_URL',
        defaultValue: 'http://10.0.2.2:8080',
      ),
    ),
  );

  late final KatalogRepository _katalog = HttpKatalogRepository(_api);
  late final MobilnaSesija _sesija = MobilnaSesija(_api,
      const BezbednoSkladisteSesije(kljuc: 'rent_a_luxury_mobilna_sesija'));
  late final Future<void> _obnovaSesije = _sesija.obnovi();

  late final ZakupRepository _zakupRepository = HttpZakupRepository(
    api: _api,
    procitajToken: () => _sesija.token,
  );

  late final LokalnaBaza _baza = LokalnaBaza(
    driftDatabase(
      name: 'rent_a_luxury',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    ),
  );

  late final IzvorZakupa _izvorZakupa = DriftIzvorZakupa(
    baza: _baza,
    server: _zakupRepository,
    korisnikId: () => _sesija.korisnikId,
  );

  late final NoviZakupRepository _noviZakupRepository = HttpNoviZakupRepository(
    api: _api,
    procitajToken: () => _sesija.token,
  );

  @override
  void dispose() {
    _api.zatvori();
    _baza.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _obnovaSesije,
      builder: (context, stanje) {
        if (stanje.connectionState != ConnectionState.done) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return _prikaziAplikaciju();
      },
    );
  }

  Widget _prikaziAplikaciju() {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<KatalogRepository>.value(value: _katalog),
        RepositoryProvider<MobilnaSesija>.value(value: _sesija),
        RepositoryProvider<RentApi>.value(value: _api),
        RepositoryProvider<ZakupRepository>.value(value: _zakupRepository),
        RepositoryProvider<IzvorZakupa>.value(value: _izvorZakupa),
        RepositoryProvider<NoviZakupRepository>.value(
          value: _noviZakupRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
            LokalniZakupiBloc(
              izvor: _izvorZakupa,
              baterija: PlatformaBaterije.instanca,
            )..add(const ZapocetoSlusanje()),
          ),
        ],
        child: MaterialApp.router(
          title: 'Rent a Luxury',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF8B6F47),
            ),
            fontFamily: 'Lato',
          ),
          routerConfig: router,
          locale: const Locale.fromSubtags(
            languageCode: 'sr',
            scriptCode: 'Latn',
          ),
          supportedLocales: const [
            Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Latn'),
          ],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
        ),
      ),
    );
  }
}
