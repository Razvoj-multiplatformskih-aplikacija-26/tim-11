import 'package:meta/meta.dart';

import '../rezultat.dart';
import 'zakup.dart';
import '../identifikatori.dart';


@immutable
final class OdbijenaOperacija {
  const OdbijenaOperacija({required this.zakupId, required this.razlog});

  final ZakupId zakupId;

  final String razlog;
}

@immutable
final class SnimakZakupa {
  const SnimakZakupa({
    required this.zakupi,
    required this.osvezenoU,
    this.cekaju = const {},
    this.odbijene= const [],
  });

  final List<Zakup> zakupi;
  final DateTime osvezenoU;

  final Set<ZakupId> cekaju;
  final List<OdbijenaOperacija> odbijene;
}

abstract interface class IzvorZakupa {

  Stream<SnimakZakupa?> posmatraj();

  Future<Rezultat<DateTime>> osvezi();

  Future<Rezultat<Zakup>> plati(ZakupId id);

  Future<Rezultat<Zakup>> otkazi(ZakupId id);

  Future<void> obrisiSve();

  Future<void> potvrdiOdbijanje(ZakupId id);

}
