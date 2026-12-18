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