import 'package:flutter/material.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../../widgets/hct_card.dart';
import '../../widgets/person_row.dart';
import '../../widgets/record_table.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/record_sheet.dart';

class WorkersPage extends StatefulWidget {
  const WorkersPage({super.key});

  @override
  State<WorkersPage> createState() => _WorkersPageState();
}

class _WorkersPageState extends State<WorkersPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final matches = demoWorkers.where((w) {
      if (_query.trim().isEmpty) return true;
      return w.name.contains(_query.trim()) ||
          w.speciality.contains(_query.trim());
    }).toList();

    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HctTokens.pagePadding,
            12,
            HctTokens.pagePadding,
            8,
          ),
          child: TextField(
            textAlign: TextAlign.start,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: S.searchHint,
              prefixIcon: const Icon(Icons.search, size: 20),
              isDense: true,
            ),
          ),
        ),
        if (wide)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
              child: RecordTable(
                emptyLabel: S.workersEmpty,
                columns: const [
                  RecordColumn(S.fieldName, flex: 3),
                  RecordColumn(S.fieldProfession, flex: 2),
                  RecordColumn(S.fieldResidency, flex: 2),
                  RecordColumn(S.recordStatus, flex: 2, align: TextAlign.end),
                ],
                rows: [
                  for (final worker in matches)
                    RecordTableRow(
                      onTap: () => showRecordSheet(
                        context,
                        title: worker.name,
                        subtitle: worker.speciality,
                        fields: [
                          (
                            S.recordLiveIn,
                            worker.liveIn ? S.liveIn : S.notLiveIn
                          ),
                          (S.recordStatus, workerStatusLabel(worker.status)),
                        ],
                      ),
                      cells: [
                        CellText(worker.name, strong: true),
                        CellText(worker.speciality),
                        CellText(worker.liveIn ? S.liveIn : S.notLiveIn),
                        StatusChip(status: worker.status),
                      ],
                    ),
                ],
              ),
            ),
          )
        else
        Expanded(
          child: matches.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      S.workersEmpty,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: context.colors.muted,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    HctTokens.pagePadding,
                    4,
                    HctTokens.pagePadding,
                    24,
                  ),
                  itemCount: matches.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final worker = matches[i];
                    return HctAppear(
                      order: i,
                      step: HctMotion.rowStagger,
                      child: HctCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 2,
                        ),
                        child: PersonRow(
                          name: worker.name,
                          detail: '${worker.speciality} · '
                              '${worker.liveIn ? S.liveIn : S.notLiveIn}',
                          status: worker.status,
                          onTap: () => showRecordSheet(
                            context,
                            title: worker.name,
                            subtitle: worker.speciality,
                            // the speciality is already the subtitle, so it
                            // is not repeated as a field
                            fields: [
                              (
                                S.recordLiveIn,
                                worker.liveIn ? S.liveIn : S.notLiveIn
                              ),
                              (S.recordStatus, workerStatusLabel(worker.status)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
