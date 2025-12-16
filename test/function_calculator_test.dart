import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/function_calculator.dart';

void main() {
  group('FunctionCalculator Logic', () {
    final calculator = FunctionCalculator();

    test('Calculates y = 8x^2 - 9x for positive numbers', () {
      // 8(2)^2 - 9(2) = 32 - 18 = 14
      expect(calculator.calculate(2), 14);
    });

    test('Calculates y = 8x^2 - 9x for zero', () {
      // 8(0) - 9(0) = 0
      expect(calculator.calculate(0), 0);
    });

    test('Calculates y = 8x^2 - 9x for negative numbers', () {
      // 8(-1)^2 - 9(-1) = 8(1) + 9 = 17
      expect(calculator.calculate(-1), 17);
    });

    test('Calculates y = 8x^2 - 9x for decimal numbers', () {
      expect(calculator.calculate(0.5), -2.5);
    });
  });
}