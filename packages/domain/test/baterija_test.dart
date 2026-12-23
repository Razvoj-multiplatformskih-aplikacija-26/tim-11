import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  group('StanjeBaterije.stedi', () {
    final slucajevi = [
      (procenat: 14, puniSe: false, stedi: true),
      (procenat: 15, puniSe: false, stedi: false),
      (procenat: 0, puniSe: false, stedi: true),
      (procenat: 5, puniSe: true, stedi: false),
      (procenat: 100, puniSe: false, stedi: false),
    ];

    for (final s in slucajevi) {
      test('${s.procenat} %, punjač: ${s.puniSe} → štedi: ${s.stedi}', () {
        final stanje = StanjeBaterije(procenat: s.procenat, puniSe: s.puniSe);

        expect(stanje.stedi, s.stedi);
      });
    }
  });
}
