import 'package:bloc/bloc.dart';
import 'package:domain/domain.dart';
import 'package:equatable/equatable.dart';

part 'lokalni_zakupi_event.dart';
part 'lokalni_zakupi_state.dart';


final class LokalniZakupiBloc
    extends Bloc<LokalniZakupiEvent, LokalniZakupiState> {
  LokalniZakupiBloc({required this.izvor})
      : super(const LokalniZakupiState()) {
        on<ZapocetoSlusanje>(_slusaj);
        on<OsvezavanjeZakupaZatrazeno> (_osvezi);
  }

  final IzvorZakupa izvor;

  Future<void> _slusaj(

      ZapocetoSlusanje event,
      Emitter<LokalniZakupiState> emit,
  )async{
    add(const OsvezavanjeZakupaZatrazeno());
    await emit.forEach<SnimakZakupa?>(
      izvor.posmatraj(),
      onData: (snimak) => LokalniZakupiState(
        procitano: true,
        snimak: snimak,
        veza: state.veza,
        osvezavanjeUToku: state.osvezavanjeUToku,
        greska: state.greska,
      ),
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


  bool _bezVeze(DomenskaGreska greska) =>
      greska is ServerskaGreska && greska.kod == 'server_nedostupan';

}
