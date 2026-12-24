String? validateName(String? value) {
  final name = value?.trim() ?? '';
  if (name.isEmpty) {
    return "Введіть ім'я";
  }
  if (name.contains(RegExp(r'\d'))) {
    return "Ім'я не може містити цифри";
  }
  return null;
}

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Введіть правильну пошту';
  }
  return null;
}

String? validatePassword(String? value) {
  if ((value ?? '').length < 8) {
    return 'Пароль має містити мінімум 8 символів';
  }
  return null;
}

String? validateDeviceName(String? value) {
  if ((value ?? '').trim().isEmpty) {
    return 'Введіть назву';
  }
  return null;
}
