import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';
import 'row_button.dart';

/// A column in a record table: its heading, and how much of the width it
/// takes relative to the others.
class RecordColumn {
  const RecordColumn(this.label, {this.flex = 1, this.align = TextAlign.start});

  final String label;
  final int flex;
  final TextAlign align;
}

/// A real table for a wide screen: a heading row, then rows that answer
/// the pointer and the keyboard, each opening its record.
class RecordTable extends StatelessWidget {
  const RecordTable({
    super.key,
    required this.columns,
    required this.rows,
    required this.emptyLabel,
  });

  final List<RecordColumn> columns;
  final List<RecordTableRow> rows;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HctTokens.radiusCard),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        children: [
          // headings are not interactive, so they sit outside the buttons
          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: colors.raised,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(HctTokens.radiusCard),
              ),
            ),
            child: Row(
              children: [
                for (final c in columns)
                  Expanded(
                    flex: c.flex,
                    child: Text(
                      c.label,
                      textAlign: c.align,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colors.muted,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (rows.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                emptyLabel,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: colors.muted),
              ),
            )
          else
            for (var i = 0; i < rows.length; i++)
              Column(
                children: [
                  if (i > 0) Divider(height: 1, color: colors.border),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: RowButton(
                      onTap: rows[i].onTap,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          for (var c = 0; c < columns.length; c++)
                            Expanded(
                              flex: columns[c].flex,
                              child: Align(
                                alignment: columns[c].align == TextAlign.end
                                    ? AlignmentDirectional.centerEnd
                                    : AlignmentDirectional.centerStart,
                                child: rows[i].cells[c],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
        ],
      ),
    );
  }
}

class RecordTableRow {
  const RecordTableRow({required this.cells, required this.onTap});

  final List<Widget> cells;
  final VoidCallback? onTap;
}

/// One cell of text, so every table row uses the same two weights.
class CellText extends StatelessWidget {
  const CellText(this.text, {super.key, this.strong = false});

  final String text;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Text(
      text,
      textAlign: TextAlign.start,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 13,
        fontWeight: strong ? FontWeight.w600 : FontWeight.w400,
        color: strong ? colors.text : colors.muted,
      ),
    );
  }
}
