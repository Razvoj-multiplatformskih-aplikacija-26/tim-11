part of 'lokalni_zakupi_bloc.dart';

enum StanjeVeze {nepoznato, povezan, bezVeze}

final class LokalniZakupiState extends Equatable{

  const LokalniZakupiState({
    this.procitano=false,
    this.snimak,
    this.veza =StanjeVeze.nepoznato,
    this.osvezavanjeUToku=false,
    this.greska
  });

  final bool procitano;
  final SnimakZakupa? snimak;
  final StanjeVeze veza;
  final bool osvezavanjeUToku;
  final DomenskaGreska? greska;


  LokalniZakupiState copyWith({
    StanjeVeze? veza,
    bool? osvezavanjeUToku,
    DomenskaGreska? greska,
    bool bezGreske = false,
  }) => LokalniZakupiState(
    procitano: procitano,
    snimak: snimak,
    veza: veza ?? this.veza,
    osvezavanjeUToku: osvezavanjeUToku ?? this.osvezavanjeUToku,
    greska: bezGreske ? null : greska ?? this.greska,
  );


  @override
  List<Object?> get props => [
    procitano,
    snimak,
    veza,
    osvezavanjeUToku,
    greska,
  ];
}


