import 'package:ai_first_developer_workspace/app/theme.dart';
import 'package:ai_first_developer_workspace/core/errors/failure.dart';
import 'package:ai_first_developer_workspace/core/errors/result.dart';
import 'package:ai_first_developer_workspace/features/home/data/repositories/home_repository.dart';
import 'package:ai_first_developer_workspace/features/home/presentation/screens/home_screen.dart';
import 'package:ai_first_developer_workspace/features/home/presentation/view_models/home_view_model.dart';
import 'package:ai_first_developer_workspace/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('HomeScreen shows checks after successful load', (tester) async {
    await tester.pumpWidget(
      const _TestApp(
        repository: _FakeHomeRepository(result: Success(['Provider', 'Tests'])),
      ),
    );

    await tester.tap(find.text('Load proof feature'));
    await tester.pumpAndSettle();

    expect(find.text('Loaded 2 architecture checks'), findsOneWidget);
    expect(find.text('- Provider'), findsOneWidget);
    expect(find.text('- Tests'), findsOneWidget);
  });

  testWidgets('HomeScreen shows retry copy after failed load', (tester) async {
    await tester.pumpWidget(
      const _TestApp(
        repository: _FakeHomeRepository(
          result: Err(Failure.unexpected(message: 'broken')),
        ),
      ),
    );

    await tester.tap(find.text('Load proof feature'));
    await tester.pumpAndSettle();

    expect(find.text('The proof feature could not load.'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}

class _TestApp extends StatelessWidget {
  const _TestApp({required this.repository});

  final HomeRepository repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeViewModel>(
      create: (_) => HomeViewModel(repository),
      child: MaterialApp(
        theme: AppTheme.light(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const HomeScreen(),
      ),
    );
  }
}

class _FakeHomeRepository implements HomeRepository {
  const _FakeHomeRepository({required this.result});

  final Result<List<String>, Failure> result;

  @override
  Future<Result<List<String>, Failure>> loadArchitectureChecks() async {
    return result;
  }
}
