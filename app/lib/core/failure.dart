import '../app/strings.dart';

/// One sealed type for everything that can go wrong on the way to the
/// database, so a screen has five cases to handle and no codes to read.
sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class NotAllowed extends Failure {
  const NotAllowed() : super(S.notAllowed);
}

final class NotFound extends Failure {
  const NotFound() : super(S.notFound);
}

final class Invalid extends Failure {
  const Invalid(super.message);
}

final class NoConnection extends Failure {
  const NoConnection() : super(S.noConnection);
}

final class UnknownFailure extends Failure {
  const UnknownFailure() : super(S.unknown);
}

final class BadCredentials extends Failure {
  const BadCredentials() : super(S.badCredentials);
}
