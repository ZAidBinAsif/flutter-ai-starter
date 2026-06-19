import 'failure.dart';

Failure mapObjectToFailure(Object error) {
  return Failure.unexpected(message: error.toString());
}
