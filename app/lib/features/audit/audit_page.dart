import 'package:flutter/material.dart';

import '../../app/format/hct_format.dart';
import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../../widgets/hct_card.dart';
import '../../widgets/record_table.dart';

/// The audit list: what changed, who changed it, and why. No edit and
/// no delete anywhere, because the table refuses both.
class AuditPage extends StatefulWidget {
  const AuditPage({super.key});

  @override
  State<AuditPage> createState() => _AuditPageState();
}

class _AuditPageState extends State<AuditPage> {
  String _filter = 'all';

  static const _filters = <(String, String)>[
    ('all', S.actionAll),
    ('role_change', S.actionRole),
    ('update', S.actionUpdate),
    ('insert', S.actionInsert),
    ('archive', S.actionArchive),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final events = _filter == 'all'
        ? demoAudit
        : demoAudit.where((e) => e.action == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          S.auditTitle,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colors.text,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.border),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(
                HctTokens.pagePadding,
                // the chips need air under the header's hairline
                12,
                HctTokens.pagePadding,
                10,
              ),
              children: [
                for (final (value, label) in _filters)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: _FilterChip(
                      label: label,
                      selected: _filter == value,
                      onTap: () => setState(() => _filter = value),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HctTokens.pagePadding,
              0,
              HctTokens.pagePadding,
              8,
            ),
            child: Text(
              S.count(HctFormat.integer(events.length), S.unitChange),
              style: TextStyle(fontSize: 12, color: colors.muted),
            ),
          ),
          if (wide)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: RecordTable(
                  emptyLabel: S.auditEmpty,
                  columns: const [
                    RecordColumn(S.recordWhen, flex: 2),
                    RecordColumn(S.recordType, flex: 2),
                    RecordColumn(S.fieldName, flex: 3),
                    RecordColumn(S.reason, flex: 3),
                    RecordColumn(S.actor, flex: 2),
                  ],
                  rows: [
                    for (final event in events)
                      RecordTableRow(
                        onTap: () => _showDetail(event),
                        cells: [
                          CellText(
                            HctFormat.dateShort(event.time),
                            strong: true,
                          ),
                          CellText(_actionLabel(event.action)),
                          CellText(event.entityId),
                          CellText(event.reason ?? S.noReason),
                          CellText(event.actorName),
                        ],
                      ),
                  ],
                ),
              ),
            )
          else
          Expanded(
            child: events.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        S.auditEmpty,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.muted,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      HctTokens.pagePadding,
                      0,
                      HctTokens.pagePadding,
                      24,
                    ),
                    itemCount: events.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => HctAppear(
                      order: i,
                      step: HctMotion.rowStagger,
                      child: _AuditRow(
                        event: events[i],
                        onTap: () => _showDetail(events[i]),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDetail(DemoAuditEvent event) async {
    final colors = context.colors;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HctTokens.radiusCard),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_actionLabel(event.action)} · ${event.entityId}',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: colors.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${S.actor}: ${event.actorName} · '
                '${HctFormat.dateShort(event.time)} '
                '${HctFormat.timeOfDay(event.time)}',
                style: TextStyle(fontSize: 12, color: colors.muted),
              ),
              const SizedBox(height: 12),
              Text(
                '${S.reason}: ${event.reason ?? S.noReason}',
                style: TextStyle(fontSize: 13, color: colors.text),
              ),
              if (event.before != null || event.after != null) ...[
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _DiffColumn(
                        title: S.before,
                        values: event.before ?? const {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _DiffColumn(
                        title: S.after,
                        values: event.after ?? const {},
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _actionLabel(String action) => switch (action) {
      'role_change' => S.actionRole,
      'update' => S.actionUpdate,
      'insert' => S.actionInsert,
      'archive' => S.actionArchive,
      _ => S.actionAll,
    };

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? colors.primary : colors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? colors.onPrimary : colors.muted,
          ),
        ),
      ),
    );
  }
}

class _AuditRow extends StatelessWidget {
  const _AuditRow({required this.event, required this.onTap});

  final DemoAuditEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return HctCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.primaryTint,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _actionLabel(event.action),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  event.entityId,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.text,
                  ),
                ),
              ),
              Text(
                '${HctFormat.dateShort(event.time)} '
                '${HctFormat.timeOfDay(event.time)}',
                style: TextStyle(fontSize: 11, color: colors.muted),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            event.reason ?? S.noReason,
            style: TextStyle(fontSize: 12, color: colors.muted),
          ),
        ],
      ),
    );
  }
}

class _DiffColumn extends StatelessWidget {
  const _DiffColumn({required this.title, required this.values});

  final String title;
  final Map<String, String> values;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: colors.muted,
          ),
        ),
        const SizedBox(height: 6),
        for (final entry in values.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              '${entry.key}: ${entry.value}',
              style: TextStyle(fontSize: 12, color: colors.text),
            ),
          ),
      ],
    );
  }
}
