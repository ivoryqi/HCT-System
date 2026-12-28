import 'failure.dart';

/// Reads return a result; writes return a nullable failure. Two shapes,
/// both impossible to ignore by accident.
sealed class Result<T> {
  const Result();

  T? get valueOrNull => switch (this) {
        Ok(:final value) => value,
        Err() => null,
      };

  Failure? get failureOrNull => switch (this) {
        Ok() => null,
        Err(:final failure) => failure,
      };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}

/// Rows plus the count the server returned with them.
class Paged<T> {
  const Paged({required this.rows, required this.total});
  final List<T> rows;
  final int total;
}
