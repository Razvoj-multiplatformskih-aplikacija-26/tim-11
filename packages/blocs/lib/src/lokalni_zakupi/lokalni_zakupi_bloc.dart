import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:domain/domain.dart';
import 'package:equatable/equatable.dart';

part 'lokalni_zakupi_event.dart';
part 'lokalni_zakupi_state.dart';


final class LokalniZakupiBloc
    extends Bloc<LokalniZakupiEvent, LokalniZakupiState> {
  LokalniZakupiBloc({required this.izvor, this.baterija})
      : super(const LokalniZakupiState()) {
        on<ZapocetoSlusanje>(_slusaj);
        on<OsvezavanjeZakupaZatrazeno> (_osvezi);
        on<PlacanjeZakupaZatrazeno>(
              (event, emit) => _akcija(emit, event.id, izvor.plati),
        );
        on<OtkazivanjeZakupaZatrazeno>(
              (event, emit) => _akcija(emit, event.id, izvor.otkazi),
        );
        on<ObavestenjeProcitano>(
              (event, emit) => emit(state.copyWith(bezObavestenja: true)),
        );
        on<OdbijanjePotvrdjeno>(
              (event, emit) => izvor.potvrdiOdbijanje(event.id),
        );
  }

  final IzvorZakupa izvor;
  final Baterija? baterija;
  Timer? _tajmer;

  Future<void> _slusaj(

      ZapocetoSlusanje event,
      Emitter<LokalniZakupiState> emit,
  )async{
    add(const OsvezavanjeZakupaZatrazeno());

    _tajmer ??= Timer.periodic(const Duration(seconds: 15), (_) async {
      if (!(state.snimak?.cekaju.isNotEmpty ?? false)) return;
      if (await _stedi()) return;
      if (isClosed) return;

      add(const OsvezavanjeZakupaZatrazeno());
    });

    await emit.forEach<SnimakZakupa?>(
      izvor.posmatraj(),
      onData: (snimak) => state.saSnimkom(snimak),
    );
  }

  Future<void> _osvezi(
      OsvezavanjeZakupaZatrazeno event,
      Emitter<LokalniZakupiState> emit,
      )async{

      if(state.osvezavanjeUToku) return;
      emit (state.copyWith(osvezavanjeUToku: true));

      final rezultat = await izvor.osvezi();

      emit(switch (rezultat){
        Uspeh()=>state.copyWith(
          osvezavanjeUToku: false,
          veza: StanjeVeze.povezan,
          bezGreske: true,
        ),

        Neuspeh(:final greska) => state.copyWith(
          osvezavanjeUToku: false,
          veza: _bezVeze(greska) ? StanjeVeze.bezVeze : StanjeVeze.povezan,
          greska: greska,
        ),
      });
  }

  Future<void> _akcija(
      Emitter<LokalniZakupiState> emit,
      ZakupId id,
      Future<Rezultat<Zakup>> Function(ZakupId) akcija,
      ) async {
    if (state.akcijaUToku != null) return;

    emit(state.copyWith(akcijaUToku: id, bezObavestenja: true));

    final rezultat = await akcija(id);

    switch (rezultat) {
      case Uspeh(:final vrednost):
        emit(
          state.copyWith(bezAkcije: true, obavestenje: AkcijaUspela(vrednost)),
        );

      case Neuspeh(:final greska):
        emit(
          state.copyWith(
            bezAkcije: true,
            obavestenje: AkcijaOdbijena(greska),
            veza: _bezVeze(greska) ? StanjeVeze.bezVeze : StanjeVeze.povezan,
          ),
        );
        add(const OsvezavanjeZakupaZatrazeno());
    }
  }

  @override
  Future<void> close() {
    _tajmer?.cancel();
    return super.close();
  }

  Future<bool> _stedi() async {
    try {
      return (await baterija?.procitaj())?.stedi ?? false;
    } on Exception {
      return false;
    }
  }

  bool _bezVeze(DomenskaGreska greska) =>
      greska is ServerskaGreska && greska.kod == 'server_nedostupan';

}
