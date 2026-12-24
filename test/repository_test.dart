import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_server.dart';
import 'fakes.dart';

void main() {
  const email = 'stepan@example.com';

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('помилка сервера при неправильному паролі', () async {
    final services = createServices();

    await expectLater(
      services.auth.login(email, 'wrong-password'),
      throwsA(
        isA<AppException>().having(
          (error) => error.message,
          'message',
          'Неправильна пошта або пароль',
        ),
      ),
    );
  });

  test('без мережі дані беруться з кешу', () async {
    final server = FakeServer();
    final services = createServices(server: server);
    await services.auth.login(email, 'password1');
    await services.devices.getDevices();

    server.isAvailable = false;

    expect((await services.auth.getCurrentUser())?.email, email);
    expect((await services.devices.getDevices()).single.name, 'Полив');
    await expectLater(
      services.devices.addDevice('Лампа'),
      throwsA(isA<NetworkException>()),
    );
  });

  test('без мережі та кешу буде помилка', () async {
    final server = FakeServer()..isAvailable = false;
    final services = createServices(server: server);

    await expectLater(
      services.devices.getDevices(),
      throwsA(isA<NetworkException>()),
    );
  });
}
