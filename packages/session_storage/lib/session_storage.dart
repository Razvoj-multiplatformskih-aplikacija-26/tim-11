import 'package:api_contract/api_contract.dart';


abstract interface class SkladisteSesije {
  Future<PrijavaOdgovor?> ucitaj();
  Future<void> sacuvaj(PrijavaOdgovor sesija);
  Future<void> obrisi();
}


