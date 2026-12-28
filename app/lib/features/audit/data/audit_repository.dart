import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/failure_mapper.dart';
import '../../../core/result.dart';
import '../domain/audit_event.dart';

class AuditRepository {
  AuditRepository(this._db);
  final SupabaseClient _db;

  /// One call returns the page and the total for the same filters, so
  /// the number under the list is the database's count, not the length
  /// of the list that happened to arrive.
  Future<Result<Paged<AuditEvent>>> page({
    required AuditFilter filter,
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      final result = await _db.rpc(
        'audit_page',
        params: filter.toParams(limit: limit, offset: offset),
      ) as Map<String, dynamic>;

      final rows = (result['rows'] as List<dynamic>)
          .map((row) =>
              AuditEvent.fromJson(row as Map<String, dynamic>))
          .toList();

      return Ok(
        Paged(rows: rows, total: (result['total'] as num).toInt()),
      );
    } catch (error) {
      return Err(mapError(error));
    }
  }
}
