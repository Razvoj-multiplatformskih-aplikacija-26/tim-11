import 'package:domain/domain.dart';

import 'baterija_api.g.dart';

abstract final class PlatformaBaterije {
  static Baterija instanca = KanalBaterija();
}

final class KanalBaterija implements Baterija {
  KanalBaterija({BaterijaApi? api}) : _api = api ?? BaterijaApi();

  final BaterijaApi _api;

  @override
  Future<StanjeBaterije?> procitaj() async {
    final poruka = await _api.procitaj();
    if (poruka == null) return null;

    return StanjeBaterije(procenat: poruka.procenat, puniSe: poruka.puniSe);
  }
}

final class NepoznataBaterija implements Baterija {
  static void registerWith() =>
      PlatformaBaterije.instanca = NepoznataBaterija();

  @override
  Future<StanjeBaterije?> procitaj() async => null;
}
