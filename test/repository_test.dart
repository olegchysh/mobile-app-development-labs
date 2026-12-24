import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/data/local_auth_repository.dart';
import 'package:my_project/data/local_device_repository.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const user = User(name: 'Степан', email: 'stepan@example.com');

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('реєстрація і вхід', () async {
    final repository = LocalAuthRepository();

    await repository.register(user, 'password1');
    await expectLater(
      repository.register(user, 'password1'),
      throwsA(isA<AppException>()),
    );
    await expectLater(
      repository.login(user.email, 'wrong'),
      throwsA(isA<AppException>()),
    );
    expect((await repository.login(user.email, 'password1')).name, 'Степан');

    await repository.logout();
    expect(await repository.getCurrentUser(), isNull);
  });

  test('додавання, зміна і видалення пристрою', () async {
    final repository = LocalDeviceRepository();

    await repository.addDevice('Лампа');
    final device = (await repository.getDevices()).last;
    expect(device.name, 'Лампа');

    await repository.updateDevice(device.copyWith(name: 'Обігрівач'));
    expect((await repository.getDevices()).last.name, 'Обігрівач');

    await repository.deleteDevice(device.id);
    expect(await repository.getDevices(), hasLength(2));
  });
}
