import 'package:domain/domain.dart';
import 'package:test/test.dart';
import 'package:ui_text/ui_text.dart';

void main() {
  test('"nema veze" i "server je odbio" korisnik čita različito', () {
    const nemaVeze = ServerskaGreska('server_nedostupan');
    const odbijeno = ServerskaGreska('nedozvoljen_prelaz');

    expect(nemaVeze.poruka, contains('nije dostupan'));
    expect(odbijeno.poruka, isNot(nemaVeze.poruka));
  });

  test('isti sukob ima istu poruku iz domena i sa servera', () {
    final izDomena = NedozvoljenPrelaz(
      od: const Odbijen(razlog: 'Na popravci.'),
      ka: Otkazan(otkazanoU: DateTime.utc(2026, 12, 23), besplatno: true),
    );

    expect(const ServerskaGreska('nedozvoljen_prelaz').poruka, izDomena.poruka);
  });

  test('granice trajanja dolaze sa servera u poruku', () {
    const greska = ServerskaGreska(
      'nedozvoljeno_trajanje',
      podaci: {'minDana': 1, 'maxDana': 30},
    );

    expect(greska.poruka, 'Zakup traje od 1 do 30 dana.');
  });

  test('nepoznat kod i greška van domena daju opštu poruku', () {
    const opsta = 'Došlo je do greške. Pokušaj ponovo.';

    expect(const ServerskaGreska('nesto_novo').poruka, opsta);
    expect(porukaGreskeZakupa(StateError('x')), opsta);
  });
}
