import 'package:meta/meta.dart';

import '../rezultat.dart';
import 'zakup.dart';

@immutable
final class SnimakZakupa{

  const SnimakZakupa({required this.zakupi, required this.osvezenoU});

  final List<Zakup> zakupi;
  final DateTime osvezenoU;
}


abstract interface class IzvorZakupa {

  Stream<SnimakZakupa?> posmatraj();

  Future<Rezultat<DateTime>> osvezi();

}
