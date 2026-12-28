import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../features/users/domain/app_user.dart';

final supabaseProvider =
    Provider<SupabaseClient>((ref) => Supabase.instance.client);

/// Fires on sign-in, sign-out and token refresh, so anything that reads
/// the session rebuilds without polling.
final authStateProvider = StreamProvider<AuthState>(
  (ref) => ref.watch(supabaseProvider).auth.onAuthStateChange,
);

class Session {
  const Session({
    required this.userId,
    required this.fullName,
    required this.role,
    required this.isActive,
  });

  final String userId;
  final String fullName;
  final AppRole? role;
  final bool isActive;

  bool get isAdmin => role == AppRole.admin;
}

/// The profile and the role, read with the caller's own token: RLS
/// decides what comes back, not this code.
final sessionProvider = FutureProvider<Session?>((ref) async {
  ref.watch(authStateProvider);
  final db = ref.watch(supabaseProvider);

  final user = db.auth.currentUser;
  if (user == null) return null;

  final profile = await db
      .from('profiles')
      .select('id, full_name, is_active')
      .eq('id', user.id)
      .single();

  final roleRow = await db
      .from('user_roles')
      .select('role')
      .eq('user_id', user.id)
      .maybeSingle();

  return Session(
    userId: profile['id'] as String,
    fullName: profile['full_name'] as String,
    role: AppRole.parse(roleRow?['role'] as String?),
    isActive: profile['is_active'] as bool? ?? false,
  );
});
