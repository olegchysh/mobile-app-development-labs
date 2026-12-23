import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/main.dart';

void main() {
  Future<void> openApp(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const GreenhouseApp());
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  const sizes = {'телефон': Size(375, 667), 'планшет': Size(800, 1280)};

  for (final item in sizes.entries) {
    testWidgets('переходи між екранами: ${item.key}', (tester) async {
      await openApp(tester, item.value);

      await tapOn(tester, find.text('Створити акаунт'));
      expect(find.text('Реєстрація'), findsOneWidget);

      await tapOn(tester, find.text('Вже є акаунт'));
      await tapOn(tester, find.text('Увійти'));
      expect(find.text('Моя теплиця'), findsOneWidget);

      await tapOn(tester, find.byTooltip('Профіль'));
      expect(find.text('Степан Ткачишин'), findsOneWidget);

      await tapOn(tester, find.text('Вийти'));
      expect(find.text('Увійти'), findsOneWidget);
    });
  }
}
