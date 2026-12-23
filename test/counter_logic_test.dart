import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/counter_logic.dart';

void main() {
  test('ціле число додається до лічильника', () {
    expect(applyInput(10, '5'), 15);
    expect(applyInput(10, '+5'), 15);
    expect(applyInput(10, '-15'), -5);
    expect(applyInput(10, ' 7 '), 17);
  });

  test('точна команда обнуляє лічильник', () {
    expect(applyInput(42, 'Avada Kedavra'), 0);
  });

  test('невалідне введення повертає null', () {
    const invalidInputs = [
      '',
      ' ',
      'abc',
      '1.5',
      '1,5',
      '5a',
      '--5',
      '@#!',
      '0x10',
      'avada kedavra',
      ' Avada Kedavra',
      '99999999999999999999',
    ];

    for (final input in invalidInputs) {
      expect(applyInput(10, input), isNull, reason: 'input: "$input"');
    }
  });
}
