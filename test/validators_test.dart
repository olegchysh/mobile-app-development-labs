import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/domain/validators.dart';

void main() {
  test("ім'я без цифр", () {
    expect(validateName('Степан'), isNull);
    expect(validateName('Степан1'), isNotNull);
    expect(validateName(''), isNotNull);
  });

  test('пошта з @ і доменом', () {
    expect(validateEmail('stepan@example.com'), isNull);
    expect(validateEmail('stepan'), isNotNull);
    expect(validateEmail('stepan@example'), isNotNull);
  });

  test('пароль від 8 символів', () {
    expect(validatePassword('12345678'), isNull);
    expect(validatePassword('1234567'), isNotNull);
  });
}
