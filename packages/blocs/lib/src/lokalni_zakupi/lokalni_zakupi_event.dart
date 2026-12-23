part of 'lokalni_zakupi_bloc.dart';


sealed class LokalniZakupiEvent {
  const LokalniZakupiEvent();
}


final class ZapocetoSlusanje extends LokalniZakupiEvent {
  const ZapocetoSlusanje();
}

final class OsvezavanjeZakupaZatrazeno extends LokalniZakupiEvent {
  const OsvezavanjeZakupaZatrazeno();
}

final class PlacanjeZakupaZatrazeno extends LokalniZakupiEvent {
  const PlacanjeZakupaZatrazeno(this.id);

  final ZakupId id;
}

final class OtkazivanjeZakupaZatrazeno extends LokalniZakupiEvent {
  const OtkazivanjeZakupaZatrazeno(this.id);

  final ZakupId id;
}

final class ObavestenjeProcitano extends LokalniZakupiEvent {
  const ObavestenjeProcitano();
}

final class OdbijanjePotvrdjeno extends LokalniZakupiEvent {
  const OdbijanjePotvrdjeno(this.id);

  final ZakupId id;
}