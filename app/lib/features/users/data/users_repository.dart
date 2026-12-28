import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../app/strings.dart';
import '../../../core/failure.dart';
import '../../../core/failure_mapper.dart';
import '../../../core/result.dart';
import '../domain/app_user.dart';

class UsersRepository {
  UsersRepository(this._db);
  final SupabaseClient _db;

  /// list_users() is security definer and returns nothing unless the
  /// caller is an admin, so an employee gets an empty list, not an
  /// error and not a leak.
  Future<Result<List<AppUser>>> list() async {
    try {
      final rows = await _db.rpc('list_users') as List<dynamic>;
      return Ok(
        rows
            .map((row) => AppUser.fromJson(row as Map<String, dynamic>))
            .toList(),
      );
    } catch (error) {
      return Err(mapError(error));
    }
  }

  /// The reason is required here and again inside the function, and the
  /// audit row is written by the trigger, not by this call.
  Future<Failure?> setRole({
    required String userId,
    required AppRole role,
    required String reason,
  }) async {
    if (reason.trim().length < 3) return const Invalid(S.reasonRequired);
    try {
      await _db.rpc('set_user_role', params: {
        'p_user_id': userId,
        'p_role': role.name,
        'p_reason': reason.trim(),
      });
      return null;
    } catch (error) {
      return mapError(error);
    }
  }
}
