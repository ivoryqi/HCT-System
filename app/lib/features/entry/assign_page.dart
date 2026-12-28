import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/format/hct_format.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import 'entry_form.dart';

/// Ties an available worker to a client waiting for one. Nothing is
/// written: the form validates, says what it would create, and returns.
class AssignPage extends StatefulWidget {
  const AssignPage({super.key});

  @override
  State<AssignPage> createState() => _AssignPageState();
}

class _AssignPageState extends State<AssignPage> {
  final _formKey = GlobalKey<FormState>();
  final _note = TextEditingController();

  DemoClient? _client;
  DemoWorker? _worker;
  DateTime _start = DateTime(2026, 12, 28);
  bool _saving = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final waiting = demoClients
        .where((c) => c.status == WorkerStatus.waiting)
        .toList();
    final available = demoWorkers
        .where((w) => w.status == WorkerStatus.available)
        .toList();

    return EntryFormScaffold(
      title: S.assignTitle,
      formKey: _formKey,
      submitLabel: S.saveAssign,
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
            for (final client in waiting)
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
        if (waiting.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              S.noWaitingClients,
              style: TextStyle(fontSize: 11, color: colors.muted),
            ),
          ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldWorker),
        DropdownButtonFormField<DemoWorker>(
          initialValue: _worker,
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
          onChanged: (v) => setState(() => _worker = v),
          validator: (v) => v == null ? S.required : null,
        ),
        if (available.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              S.noAvailableWorkers,
              style: TextStyle(fontSize: 11, color: colors.muted),
            ),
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
                  HctFormat.dateShort(_start),
                  style: TextStyle(fontSize: 14, color: colors.text),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.note),
        TextFormField(
          controller: _note,
          textAlign: TextAlign.start,
          maxLines: 2,
          decoration: const InputDecoration(hintText: S.noteOptional),
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _start,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _start = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(S.assignDone)),
    );
    context.pop();
  }
}
