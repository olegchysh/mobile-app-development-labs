import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/data/local_auth_repository.dart';
import 'package:my_project/data/local_device_repository.dart';
import 'package:my_project/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(375, 667), Size(800, 1280)]) {
    testWidgets('реєстрація і робота з пристроями, $size', (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        GreenhouseApp(
          authRepository: LocalAuthRepository(),
          deviceRepository: LocalDeviceRepository(),
        ),
      );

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
    });
  }
}
