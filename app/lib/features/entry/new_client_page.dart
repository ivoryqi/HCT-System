import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../app/format/hct_format.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import 'entry_form.dart';

/// A new client. Nothing is written yet: the form validates, says what it
/// would save, and returns. The write arrives with the database phase.
class NewClientPage extends StatefulWidget {
  const NewClientPage({super.key});

  @override
  State<NewClientPage> createState() => _NewClientPageState();
}

class _NewClientPageState extends State<NewClientPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _area = TextEditingController();
  final _note = TextEditingController();

  int _workers = 1;
  DateTime _start = DateTime(2026, 12, 28);
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _area.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return EntryFormScaffold(
      title: S.entryClient,
      formKey: _formKey,
      submitLabel: S.saveClient,
      saving: _saving,
      onSubmit: _submit,
      children: [
        const FieldLabel(S.fieldName),
        TextFormField(
          controller: _name,
          textAlign: TextAlign.start,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(hintText: S.hintClientName),
          validator: validateName,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldPhone),
        TextFormField(
          controller: _phone,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(11),
          ],
          decoration: const InputDecoration(hintText: S.hintPhone),
          validator: validatePhone,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldArea),
        TextFormField(
          controller: _area,
          textAlign: TextAlign.start,
          decoration: const InputDecoration(hintText: S.hintArea),
          validator: (v) =>
              (v ?? '').trim().isEmpty ? S.required : null,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldWorkersNeeded),
        SegmentedButton<int>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: 1, label: Text('1')),
            ButtonSegment(value: 2, label: Text('2')),
            ButtonSegment(value: 3, label: Text('3')),
          ],
          selected: {_workers},
          onSelectionChanged: (s) => setState(() => _workers = s.first),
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
      const SnackBar(content: Text(S.savedLocal)),
    );
    context.pop();
  }
}
