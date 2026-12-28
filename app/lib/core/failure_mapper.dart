import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'failure.dart';

/// One place that turns a Postgres error code into a sentence.
Failure mapError(Object error) {
  if (error is PostgrestException) {
    return switch (error.code) {
      '42501' => const NotAllowed(),
      'PGRST116' => const NotFound(),
      '22023' || '23514' || '23505' || '23503' => Invalid(error.message),
      _ => const UnknownFailure(),
    };
  }

  if (error is FunctionException) {
    return switch (error.status) {
      401 => const BadCredentials(),
      403 => const NotAllowed(),
      _ => const UnknownFailure(),
    };
  }

  if (error is AuthException) {
    return switch (error.statusCode) {
      '400' || '401' => const BadCredentials(),
      _ => Invalid(error.message),
    };
  }

  if (error is SocketException || error is TimeoutException) {
    return const NoConnection();
  }

  return const UnknownFailure();
}
