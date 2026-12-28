import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/failure.dart';
import '../../../core/failure_mapper.dart';

/// Account creation is the one operation that needs the secret key, so
/// it lives in an Edge Function and never in the app.
class AdminUsersApi {
  AdminUsersApi(this._db);
  final SupabaseClient _db;

  Future<Failure?> create({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) =>
      _invoke({
        'action': 'create',
        'email': email.trim(),
        'password': password,
        'fullName': fullName.trim(),
        'phone': phone,
      });

  Future<Failure?> setPassword({
    required String userId,
    required String password,
  }) =>
      _invoke({
        'action': 'set_password',
        'userId': userId,
        'password': password,
      });

  Future<Failure?> setActive({
    required String userId,
    required bool isActive,
  }) =>
      _invoke({
        'action': 'set_active',
        'userId': userId,
        'isActive': isActive,
      });

  Future<Failure?> _invoke(Map<String, dynamic> body) async {
    try {
      final response = await _db.functions.invoke('admin-users', body: body);
      if (response.status == 200) return null;
      return const UnknownFailure();
    } on FunctionException catch (error) {
      if (error.status == 403) return const NotAllowed();
      final details = error.details;
      if (details is Map && details['error'] is String) {
        return Invalid(details['error'] as String);
      }
      return mapError(error);
    } catch (error) {
      return mapError(error);
    }
  }
}
