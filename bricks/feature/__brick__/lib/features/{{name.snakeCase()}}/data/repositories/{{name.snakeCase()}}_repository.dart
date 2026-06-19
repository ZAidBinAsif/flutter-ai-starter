import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';

abstract interface class {{name.pascalCase()}}Repository {
  Future<Result<void, Failure>> load();
}

class {{name.pascalCase()}}RepositoryImpl implements {{name.pascalCase()}}Repository {
  const {{name.pascalCase()}}RepositoryImpl();

  @override
  Future<Result<void, Failure>> load() async {
    return const Success(null);
  }
}
