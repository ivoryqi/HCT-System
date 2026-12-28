import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/failure.dart';
import '../../../core/failure_mapper.dart';

class AuthRepository {
  AuthRepository(this._db);
  final SupabaseClient _db;

  bool get isSignedIn => _db.auth.currentSession != null;

  Future<Failure?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _db.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on AuthException catch (error) {
      if (error.message.toLowerCase().contains('invalid')) {
        return const BadCredentials();
      }
      return mapError(error);
    } catch (error) {
      return mapError(error);
    }
  }

  /// Local sign-out first: the token is gone from this device even if
  /// the network call fails.
  Future<void> signOut() async {
    try {
      await _db.auth.signOut();
    } catch (_) {
      // already signed out locally
    }
  }
}
