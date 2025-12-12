import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/function_calculator.dart';

void main() {
  group('FunctionCalculator tests', () {
    test('calculate() should return correct values', () {
      final calc = FunctionCalculator();

      expect(calc.calculate(0), 0);          // 0 - 0 - 0
      expect(calc.calculate(1), 1 - 1 - 1);  // -1
      expect(calc.calculate(2), 8 - 4 - 2);  // 2
      expect(calc.calculate(-1), -1 - 1 + 1); // -1
    });
  });
}
