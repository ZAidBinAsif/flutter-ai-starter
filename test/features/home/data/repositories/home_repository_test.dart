import 'package:ai_first_developer_workspace/core/errors/result.dart';
import 'package:ai_first_developer_workspace/core/errors/failure.dart';
import 'package:ai_first_developer_workspace/features/home/data/repositories/home_repository.dart';
import 'package:ai_first_developer_workspace/features/home/data/services/home_local_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('HomeRepository returns checks when service succeeds', () async {
    const repository = HomeRepositoryImpl(HomeLocalService());

    final result = await repository.loadArchitectureChecks();

    expect(result, isA<Success<List<String>, Failure>>());
    expect(
      (result as Success<List<String>, Failure>).value,
      contains('ChangeNotifier ViewModel'),
    );
  });

  test('HomeRepository maps service errors to Err', () async {
    const repository = HomeRepositoryImpl(HomeLocalService(shouldFail: true));

    final result = await repository.loadArchitectureChecks();

    expect(result, isA<Err<List<String>, Failure>>());
  });
}
