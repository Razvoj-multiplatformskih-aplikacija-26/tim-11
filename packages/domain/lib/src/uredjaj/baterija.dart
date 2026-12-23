import 'package:meta/meta.dart';

@immutable
final class StanjeBaterije {
  const StanjeBaterije({required this.procenat, required this.puniSe});

  final int procenat;
  final bool puniSe;

  bool get stedi => procenat < 15 && !puniSe;
}

abstract interface class Baterija {
  Future<StanjeBaterije?> procitaj();
}
