import 'package:ai_first_developer_workspace/core/errors/failure.dart';
import 'package:ai_first_developer_workspace/core/errors/result.dart';
import 'package:ai_first_developer_workspace/features/home/data/repositories/home_repository.dart';
import 'package:ai_first_developer_workspace/features/home/presentation/view_models/home_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('HomeViewModel exposes checks when repository succeeds', () async {
    final viewModel = HomeViewModel(
      const _FakeHomeRepository(result: Success(['Rule', 'Test'])),
    );

    await viewModel.load();

    expect(viewModel.isLoading, isFalse);
    expect(viewModel.checks, ['Rule', 'Test']);
    expect(viewModel.failure, isNull);
  });

  test('HomeViewModel exposes failure when repository fails', () async {
    final viewModel = HomeViewModel(
      const _FakeHomeRepository(
        result: Err(Failure.unexpected(message: 'broken')),
      ),
    );

    await viewModel.load();

    expect(viewModel.isLoading, isFalse);
    expect(viewModel.checks, isEmpty);
    expect(viewModel.failure, isNotNull);
  });
}

class _FakeHomeRepository implements HomeRepository {
  const _FakeHomeRepository({required this.result});

  final Result<List<String>, Failure> result;

  @override
  Future<Result<List<String>, Failure>> loadArchitectureChecks() async {
    return result;
  }
}
