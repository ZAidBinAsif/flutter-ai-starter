sealed class Result<T, F> {
  const Result();

  R when<R>({
    required R Function(T value) success,
    required R Function(F failure) err,
  }) {
    return switch (this) {
      Success<T, F>(:final value) => success(value),
      Err<T, F>(:final failure) => err(failure),
    };
  }
}

final class Success<T, F> extends Result<T, F> {
  const Success(this.value);

  final T value;
}

final class Err<T, F> extends Result<T, F> {
  const Err(this.failure);

  final F failure;
}
