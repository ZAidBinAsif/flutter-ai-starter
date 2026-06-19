import 'package:ai_first_developer_workspace/app/theme.dart';
import 'package:ai_first_developer_workspace/design_system/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppButton golden renders light and dark states', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Theme(
                data: AppTheme.light(),
                child: AppButton(label: 'Light', onPressed: () {}),
              ),
              Theme(
                data: AppTheme.dark(),
                child: AppButton(label: 'Dark', onPressed: () {}),
              ),
            ],
          ),
        ),
      ),
    );

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/app_button_light_dark.png'),
    );
  });
}
