import 'package:ai_first_developer_workspace/app/app.dart';
import 'package:ai_first_developer_workspace/app/dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app launches and loads proof feature', (tester) async {
    await tester.pumpWidget(const AppDependencies(child: App()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Load proof feature'));
    await tester.pumpAndSettle();

    expect(find.text('Loaded 4 architecture checks'), findsOneWidget);
  });
}
