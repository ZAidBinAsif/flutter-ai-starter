import 'package:ai_first_developer_workspace/design_system/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppButton renders label and calls onPressed', (tester) async {
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(label: 'Continue', onPressed: () => taps += 1),
        ),
      ),
    );

    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pump();

    expect(taps, 1);
  });

  testWidgets('AppButton exposes semantic label and disabled state', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppButton(
            label: 'Save',
            semanticLabel: 'Save changes',
            onPressed: null,
          ),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.label == 'Save changes' &&
            widget.properties.button == true &&
            widget.properties.enabled == false,
      ),
      findsOneWidget,
    );
    expect(button.onPressed, isNull);
  });
}
