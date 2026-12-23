import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/main.dart';

void main() {
  Future<void> submit(WidgetTester tester, String input) async {
    await tester.enterText(find.byType(TextField), input);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  }

  String counterText(WidgetTester tester) {
    return tester.widget<Text>(find.byKey(const Key('counter'))).data!;
  }

  testWidgets('лічильник реагує на всі три сценарії', (tester) async {
    await tester.pumpWidget(const CounterApp());
    expect(counterText(tester), '0');

    await submit(tester, '12');
    expect(counterText(tester), '12');

    await submit(tester, '-5');
    expect(counterText(tester), '7');

    await submit(tester, 'hello');
    expect(counterText(tester), '7');
    expect(find.textContaining('Введіть ціле число'), findsOneWidget);

    await submit(tester, 'Avada Kedavra');
    expect(counterText(tester), '0');
    expect(find.textContaining('Введіть ціле число'), findsNothing);
  });
}
