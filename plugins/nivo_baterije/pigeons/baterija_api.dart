import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/baterija_api.g.dart',
    kotlinOut:
    'android/src/main/kotlin/rs/raf/rentaluxury/nivo_baterije/BaterijaApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'rs.raf.rentaluxury.nivo_baterije'),
  ),
)
class BaterijaPoruka {
  BaterijaPoruka({required this.procenat, required this.puniSe});

  int procenat;
  bool puniSe;
}

@HostApi()
abstract class BaterijaApi {
  BaterijaPoruka? procitaj();
}