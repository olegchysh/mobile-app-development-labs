import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/injection.dart';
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
    await setupFakes();

    await expectLater(
      getIt<AuthRepository>().login(email, 'wrong-password'),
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
    await setupFakes(server: server);
    await getIt<AuthRepository>().login(email, 'password1');
    await getIt<DeviceRepository>().getDevices();

    server.isAvailable = false;

    expect((await getIt<AuthRepository>().getCurrentUser())?.email, email);
    expect((await getIt<DeviceRepository>().getDevices()).single.name, 'Полив');
    await expectLater(
      getIt<DeviceRepository>().addDevice('Лампа'),
      throwsA(isA<NetworkException>()),
    );
  });

  test('без мережі та кешу буде помилка', () async {
    final server = FakeServer()..isAvailable = false;
    await setupFakes(server: server);

    await expectLater(
      getIt<DeviceRepository>().getDevices(),
      throwsA(isA<NetworkException>()),
    );
  });
}
