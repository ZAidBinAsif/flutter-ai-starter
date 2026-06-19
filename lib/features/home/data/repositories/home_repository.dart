import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../services/home_local_service.dart';

abstract interface class HomeRepository {
  Future<Result<List<String>, Failure>> loadArchitectureChecks();
}

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._service);

  final HomeLocalService _service;

  @override
  Future<Result<List<String>, Failure>> loadArchitectureChecks() async {
    try {
      final checks = await _service.fetchArchitectureChecks();
      return Success(checks);
    } on Object catch (error) {
      return Err(mapObjectToFailure(error));
    }
  }
}
