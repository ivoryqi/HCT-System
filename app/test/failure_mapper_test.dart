import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hct/core/failure.dart';
import 'package:hct/core/failure_mapper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('a policy refusal is a NotAllowed, not an unknown error', () {
    final failure = mapError(
      const PostgrestException(message: 'denied', code: '42501'),
    );
    expect(failure, isA<NotAllowed>());
  });

  test('a missing row is a NotFound', () {
    final failure = mapError(
      const PostgrestException(message: 'no rows', code: 'PGRST116'),
    );
    expect(failure, isA<NotFound>());
  });

  test('a check constraint carries the database message', () {
    final failure = mapError(
      const PostgrestException(
        message: 'swap_limit out of range',
        code: '23514',
      ),
    );
    expect(failure, isA<Invalid>());
    expect(failure.message, 'swap_limit out of range');
  });

  test('no socket is a connection failure', () {
    expect(mapError(const SocketException('down')), isA<NoConnection>());
  });

  test('anything else is unknown, never silently fine', () {
    expect(mapError(StateError('boom')), isA<UnknownFailure>());
  });
}
