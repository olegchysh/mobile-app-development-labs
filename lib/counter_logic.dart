/// Команда, яка обнуляє лічильник. Порівнюється точно, з урахуванням регістру.
const String resetCommand = 'Avada Kedavra';

/// Необов'язковий знак і лише десяткові цифри.
///
/// Сам `int.tryParse` прийняв би ще й шістнадцятковий запис, наприклад `0x10`.
final RegExp _integerPattern = RegExp(r'^[+-]?\d+$');

/// Повертає нове значення лічильника або `null`, якщо [input] невалідний.
int? applyInput(int counter, String input) {
  if (input == resetCommand) {
    return 0;
  }

  final text = input.trim();
  if (!_integerPattern.hasMatch(text)) {
    return null;
  }

  // Для числа, що не вміщується в int, tryParse поверне null.
  final number = int.tryParse(text);
  return number == null ? null : counter + number;
}
