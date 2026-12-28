import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/audit/data/audit_repository.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/users/data/admin_users_api.dart';
import '../features/users/data/users_repository.dart';
import 'session.dart';

/// The data layer, wired once. Nothing reads these until the app is
/// pointed at a project; the screens currently render demo fixtures.
final authRepositoryProvider =
    Provider((ref) => AuthRepository(ref.watch(supabaseProvider)));
final usersRepositoryProvider =
    Provider((ref) => UsersRepository(ref.watch(supabaseProvider)));
final adminUsersApiProvider =
    Provider((ref) => AdminUsersApi(ref.watch(supabaseProvider)));
final settingsRepositoryProvider =
    Provider((ref) => SettingsRepository(ref.watch(supabaseProvider)));
final auditRepositoryProvider =
    Provider((ref) => AuditRepository(ref.watch(supabaseProvider)));
