import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../app/strings.dart';
import '../../../core/failure.dart';
import '../../../core/failure_mapper.dart';
import '../../../core/result.dart';
import '../domain/app_settings.dart';

class SettingsRepository {
  SettingsRepository(this._db);
  final SupabaseClient _db;

  /// One row, readable by everyone signed in, so the app can show the
  /// swap limit to an employee without letting them change it.
  Future<Result<AppSettings>> read() async {
    try {
      final row = await _db
          .from('app_settings')
          .select(
            'swap_limit, warranty_alert_days, document_alert_days, updated_at',
          )
          .eq('id', true)
          .single();
      return Ok(AppSettings.fromJson(row));
    } catch (error) {
      return Err(mapError(error));
    }
  }

  Future<Failure?> save({
    required int swapLimit,
    required int warrantyAlertDays,
    required int documentAlertDays,
    required String reason,
  }) async {
    if (reason.trim().length < 3) {
      return const Invalid(S.reasonRequired);
    }
    try {
      await _db.rpc('update_settings', params: {
        'p_swap_limit': swapLimit,
        'p_warranty_alert_days': warrantyAlertDays,
        'p_document_alert_days': documentAlertDays,
        'p_reason': reason.trim(),
      });
      return null;
    } catch (error) {
      return mapError(error);
    }
  }
}
