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

class ClientsPage extends StatefulWidget {
  const ClientsPage({super.key});

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final matches = demoClients.where((c) {
      if (_query.trim().isEmpty) return true;
      return c.name.contains(_query.trim()) ||
          c.area.contains(_query.trim());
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
                emptyLabel: S.clientsEmpty,
                columns: const [
                  RecordColumn(S.fieldName, flex: 3),
                  RecordColumn(S.fieldArea, flex: 2),
                  RecordColumn(S.recordContracts, flex: 2),
                  RecordColumn(S.recordStatus, flex: 2, align: TextAlign.end),
                ],
                rows: [
                  for (final client in matches)
                    RecordTableRow(
                      onTap: () => showRecordSheet(
                        context,
                        title: client.name,
                        subtitle: client.area,
                        fields: [
                          (
                            S.recordContracts,
                            S.contractsCount(client.contracts)
                          ),
                          (S.recordStatus, workerStatusLabel(client.status)),
                        ],
                      ),
                      cells: [
                        CellText(client.name, strong: true),
                        CellText(client.area),
                        CellText(S.contractsCount(client.contracts)),
                        StatusChip(status: client.status),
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
                      S.clientsEmpty,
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
                    final client = matches[i];
                    return HctAppear(
                      order: i,
                      step: HctMotion.rowStagger,
                      child: HctCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 2,
                        ),
                        child: PersonRow(
                          name: client.name,
                          detail: '${client.area} · '
                              '${S.contractsCount(client.contracts)}',
                          status: client.status,
                          onTap: () => showRecordSheet(
                            context,
                            title: client.name,
                            subtitle: client.area,
                            // the area is the subtitle, so the fields carry
                            // what it does not say
                            fields: [
                              (
                                S.recordContracts,
                                S.contractsCount(client.contracts)
                              ),
                              (S.recordStatus, workerStatusLabel(client.status)),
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
