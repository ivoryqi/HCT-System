import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/failure_mapper.dart';

/// The theme mode that follows the account across devices. The device
/// keeps a copy (see theme_mode.dart); this is the account's copy.
class ThemeRepository {
  ThemeRepository(this._db);
  final SupabaseClient _db;

  Future<String?> read() async {
    try {
      final row = await _db
          .from('user_preferences')
          .select('theme_mode')
          .maybeSingle();
      return row?['theme_mode'] as String?;
    } catch (_) {
      return null;
    }
  }

  /// The only write path: the table takes no writes from a client, so
  /// the mode cannot arrive as anything else.
  Future<bool> save(String mode) async {
    try {
      await _db.rpc('set_theme_mode', params: {'p_mode': mode});
      return true;
    } catch (error) {
      mapError(error);
      return false;
    }
  }
}

final themeRepositoryProvider = Provider<ThemeRepository>(
  (ref) => ThemeRepository(Supabase.instance.client),
);
