import 'package:meta/meta.dart';

import '../rezultat.dart';
import 'zakup.dart';
import '../identifikatori.dart';

@immutable
final class SnimakZakupa{

  const SnimakZakupa({required this.zakupi, required this.osvezenoU});

  final List<Zakup> zakupi;
  final DateTime osvezenoU;
}


abstract interface class IzvorZakupa {

  Stream<SnimakZakupa?> posmatraj();

  Future<Rezultat<DateTime>> osvezi();

  Future<Rezultat<Zakup>> plati(ZakupId id);

  Future<Rezultat<Zakup>> otkazi(ZakupId id);

  Future<void> obrisiSve();

}
