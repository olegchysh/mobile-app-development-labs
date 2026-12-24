import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/injection.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(375, 667), Size(800, 1280)]) {
    testWidgets('реєстрація і робота з пристроями, $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await setupFakes();
      await tester.pumpWidget(GreenhouseApp(authCubit: getIt<AuthCubit>()));

      await tapOn(tester, find.text('Створити акаунт'));
      await tapOn(tester, find.text('Зареєструватися'));
      expect(find.text('Введіть правильну пошту'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Степан');
      await tester.enterText(fields.at(1), 'stepan@example.com');
      await tester.enterText(fields.at(2), 'password1');
      await tapOn(tester, find.text('Зареєструватися'));
      expect(find.text('Моя теплиця'), findsOneWidget);

      await tapOn(tester, find.byTooltip('Додати пристрій'));
      await tester.enterText(find.byType(TextFormField), 'Лампа');
      await tapOn(tester, find.text('Зберегти'));
      await tester.scrollUntilVisible(
        find.text('Лампа'),
        100,
        scrollable: find.byType(Scrollable).first,
      );

      await tapOn(tester, find.byTooltip('Видалити Лампа'));
      expect(find.text('Лампа'), findsNothing);

      await tapOn(tester, find.byTooltip('Профіль'));
      expect(find.text('stepan@example.com'), findsOneWidget);

      await tapOn(tester, find.text('Вийти'));
      await tapOn(tester, find.text('Так, вийти'));
      expect(find.text('Увійти'), findsOneWidget);
    });
  }

  testWidgets('без інтернету вхід заблоковано', (tester) async {
    final network = FakeNetworkService()..online = false;
    await setupFakes(network: network);
    await tester.pumpWidget(GreenhouseApp(authCubit: getIt<AuthCubit>()));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'stepan@example.com');
    await tester.enterText(fields.at(1), 'password1');
    await tapOn(tester, find.text('Увійти'));

    expect(find.text('Немає інтернету'), findsOneWidget);
  });

  testWidgets('температура і втрата мережі', (tester) async {
    final network = FakeNetworkService();
    final sensors = FakeSensorService();
    await setupFakes(network: network, sensors: sensors);
    final authCubit = getIt<AuthCubit>();
    await authCubit.login('stepan@example.com', 'password1');
    await tester.pumpWidget(GreenhouseApp(authCubit: authCubit));
    await tester.pumpAndSettle();

    sensors.controller.add('25.5');
    await tester.pumpAndSettle();
    expect(find.text('25.5 °C'), findsOneWidget);

    network.controller.add(false);
    await tester.pumpAndSettle();
    expect(find.text("Немає з'єднання з інтернетом"), findsOneWidget);
  });
}
