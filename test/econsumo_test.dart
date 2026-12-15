import 'package:flutter_test/flutter_test.dart';
import 'package:dev_econsumo/main.dart';

void main() {
  group('esFestivoNacional', () {
    test('festivos 2026-2028', () {
      expect(esFestivoNacional(DateTime(2026, 12, 25)), isTrue);
      expect(esFestivoNacional(DateTime(2027, 3, 26)), isTrue); // Viernes Santo
      expect(esFestivoNacional(DateTime(2027, 12, 25)), isTrue);
      expect(esFestivoNacional(DateTime(2028, 4, 14)), isTrue); // Viernes Santo
      expect(esFestivoNacional(DateTime(2027, 12, 24)), isFalse);
    });
  });

  group('periodoTarifario 2.0TD', () {
    // 2026-12-14 es lunes; 2026-12-19 sabado; 2026-12-25 viernes festivo.
    test('laborable', () {
      expect(periodoTarifario(DateTime(2026, 12, 14), 11), 1); // punta
      expect(periodoTarifario(DateTime(2026, 12, 14), 19), 1); // punta
      expect(periodoTarifario(DateTime(2026, 12, 14), 9), 2); // llano
      expect(periodoTarifario(DateTime(2026, 12, 14), 23), 2); // llano
      expect(periodoTarifario(DateTime(2026, 12, 14), 3), 3); // valle
    });
    test('fin de semana y festivo todo valle', () {
      expect(periodoTarifario(DateTime(2026, 12, 19), 11), 3);
      expect(periodoTarifario(DateTime(2026, 12, 25), 11), 3);
    });
  });
}
