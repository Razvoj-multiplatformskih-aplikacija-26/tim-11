part of 'lokalni_zakupi_bloc.dart';

enum StanjeVeze { nepoznato, povezan, bezVeze }

sealed class LokalniZakupiObavestenje extends Equatable {
  const LokalniZakupiObavestenje();

  @override
  List<Object?> get props => [];
}

final class AkcijaUspela extends LokalniZakupiObavestenje {
  const AkcijaUspela(this.zakup);

  final Zakup zakup;

  @override
  List<Object?> get props => [zakup];
}

final class AkcijaOdbijena extends LokalniZakupiObavestenje {
  const AkcijaOdbijena(this.greska);

  final DomenskaGreska greska;

  @override
  List<Object?> get props => [greska];
}

final class LokalniZakupiState extends Equatable {
  const LokalniZakupiState({
    this.procitano = false,
    this.snimak,
    this.veza = StanjeVeze.nepoznato,
    this.osvezavanjeUToku = false,
    this.greska,
    this.akcijaUToku,
    this.obavestenje,
  });

  final bool procitano;
  final SnimakZakupa? snimak;
  final StanjeVeze veza;
  final bool osvezavanjeUToku;
  final DomenskaGreska? greska;
  final ZakupId? akcijaUToku;
  final LokalniZakupiObavestenje? obavestenje;

  LokalniZakupiState copyWith({
    StanjeVeze? veza,
    bool? osvezavanjeUToku,
    DomenskaGreska? greska,
    bool bezGreske = false,
    ZakupId? akcijaUToku,
    bool bezAkcije = false,
    LokalniZakupiObavestenje? obavestenje,
    bool bezObavestenja = false,
  }) => LokalniZakupiState(
    procitano: procitano,
    snimak: snimak,
    veza: veza ?? this.veza,
    osvezavanjeUToku: osvezavanjeUToku ?? this.osvezavanjeUToku,
    greska: bezGreske ? null : greska ?? this.greska,
    akcijaUToku: bezAkcije ? null : akcijaUToku ?? this.akcijaUToku,
    obavestenje: bezObavestenja ? null : obavestenje ?? this.obavestenje,
  );

  LokalniZakupiState saSnimkom(SnimakZakupa? snimak) => LokalniZakupiState(
    procitano: true,
    snimak: snimak,
    veza: veza,
    osvezavanjeUToku: osvezavanjeUToku,
    greska: greska,
    akcijaUToku: akcijaUToku,
    obavestenje: obavestenje,
  );

  @override
  List<Object?> get props => [
    procitano,
    snimak,
    veza,
    osvezavanjeUToku,
    greska,
    akcijaUToku,
    obavestenje,
  ];
}
