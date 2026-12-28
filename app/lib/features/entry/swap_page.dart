import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/format/hct_format.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import 'entry_form.dart';

/// Closes one assignment and opens another. The reason is required here,
/// unlike elsewhere: a swap without a written reason is the thing the
/// audit trail exists to prevent.
class SwapPage extends StatefulWidget {
  const SwapPage({super.key});

  @override
  State<SwapPage> createState() => _SwapPageState();
}

class _SwapPageState extends State<SwapPage> {
  final _formKey = GlobalKey<FormState>();
  final _reason = TextEditingController();

  DemoClient? _client;
  DemoWorker? _replacement;
  DateTime _date = DateTime(2026, 12, 28);
  bool _saving = false;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final active = demoClients
        .where((c) => c.status == WorkerStatus.active)
        .toList();
    final available = demoWorkers
        .where((w) => w.status == WorkerStatus.available)
        .toList();

    return EntryFormScaffold(
      title: S.swapTitle,
      formKey: _formKey,
      submitLabel: S.saveSwap,
      saving: _saving,
      onSubmit: _submit,
      children: [
        const FieldLabel(S.fieldClient),
        DropdownButtonFormField<DemoClient>(
          initialValue: _client,
          isExpanded: true,
          hint: const Text(S.pickOne),
          decoration: const InputDecoration(),
          items: [
            for (final client in active)
              DropdownMenuItem(
                value: client,
                child: Text(
                  '${client.name} · ${S.contractsCount(client.contracts)}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (v) => setState(() => _client = v),
          validator: (v) => v == null ? S.required : null,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldReplacement),
        DropdownButtonFormField<DemoWorker>(
          initialValue: _replacement,
          isExpanded: true,
          hint: const Text(S.pickOne),
          decoration: const InputDecoration(),
          items: [
            for (final worker in available)
              DropdownMenuItem(
                value: worker,
                child: Text(
                  '${worker.name} · ${worker.speciality}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (v) => setState(() => _replacement = v),
          validator: (v) => v == null ? S.required : null,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldStartDate),
        InkWell(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(HctTokens.radius),
          child: InputDecorator(
            decoration: const InputDecoration(),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: colors.muted,
                ),
                const SizedBox(width: 8),
                Text(
                  HctFormat.dateShort(_date),
                  style: TextStyle(fontSize: 14, color: colors.text),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldReason),
        TextFormField(
          controller: _reason,
          textAlign: TextAlign.start,
          maxLines: 2,
          decoration: const InputDecoration(hintText: S.noteOptional),
          validator: (v) =>
              (v ?? '').trim().isEmpty ? S.swapNeedsReason : null,
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(S.swapDone)),
    );
    context.pop();
  }
}
