class AuditEvent {
  const AuditEvent({
    required this.id,
    required this.occurredAt,
    required this.actorId,
    required this.actorRole,
    required this.action,
    required this.entityTable,
    required this.entityId,
    required this.before,
    required this.after,
    required this.reason,
  });

  factory AuditEvent.fromJson(Map<String, dynamic> json) => AuditEvent(
        id: (json['id'] as num).toInt(),
        occurredAt:
            DateTime.parse(json['occurred_at'] as String).toLocal(),
        actorId: json['actor_id'] as String?,
        actorRole: json['actor_role'] as String?,
        action: json['action'] as String,
        entityTable: json['entity_table'] as String,
        entityId: json['entity_id'] as String,
        before: json['before'] as Map<String, dynamic>?,
        after: json['after'] as Map<String, dynamic>?,
        reason: json['reason'] as String?,
      );

  final int id;
  final DateTime occurredAt;
  final String? actorId;
  final String? actorRole;
  final String action;
  final String entityTable;
  final String entityId;
  final Map<String, dynamic>? before;
  final Map<String, dynamic>? after;
  final String? reason;
}

/// The filters the audit screen sends, kept in one object so the page
/// and its count cannot be built from different arguments.
class AuditFilter {
  const AuditFilter({
    this.actorId,
    this.action,
    this.entityTable,
    this.from,
    this.to,
  });

  final String? actorId;
  final String? action;
  final String? entityTable;
  final DateTime? from;
  final DateTime? to;

  Map<String, dynamic> toParams({
    required int limit,
    required int offset,
  }) =>
      {
        'p_actor': actorId,
        'p_action': action,
        'p_entity_table': entityTable,
        'p_from': from?.toUtc().toIso8601String(),
        'p_to': to?.toUtc().toIso8601String(),
        'p_limit': limit,
        'p_offset': offset,
      };
}
