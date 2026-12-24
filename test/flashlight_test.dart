import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/ui/widgets/flashlight_secret.dart';

void main() {
  testWidgets('на iOS показує діалог замість помилки', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: FlashlightSecret(child: Text('Профіль'))),
      ),
    );

    await tester.longPress(find.text('Профіль'));
    await tester.pumpAndSettle();

    expect(find.text('Ліхтарик недоступний'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });
}
