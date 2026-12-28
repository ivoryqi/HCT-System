import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../app/strings.dart';
import 'entry_form.dart';

/// A new worker. Same rules as the client form: validate here, write when
/// the database phase lands.
class NewWorkerPage extends StatefulWidget {
  const NewWorkerPage({super.key});

  @override
  State<NewWorkerPage> createState() => _NewWorkerPageState();
}

class _NewWorkerPageState extends State<NewWorkerPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _nationalId = TextEditingController();
  final _profession = TextEditingController();
  final _note = TextEditingController();

  bool _liveIn = false;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _nationalId.dispose();
    _profession.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryFormScaffold(
      title: S.entryWorker,
      formKey: _formKey,
      submitLabel: S.saveWorker,
      saving: _saving,
      onSubmit: _submit,
      children: [
        const FieldLabel(S.fieldName),
        TextFormField(
          controller: _name,
          textAlign: TextAlign.start,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(hintText: S.hintWorkerName),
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
        const FieldLabel(S.fieldNationalId),
        TextFormField(
          controller: _nationalId,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(14),
          ],
          decoration: const InputDecoration(hintText: S.hintNationalId),
          validator: validateNationalId,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldProfession),
        TextFormField(
          controller: _profession,
          textAlign: TextAlign.start,
          decoration: const InputDecoration(hintText: S.hintProfession),
          validator: (v) => (v ?? '').trim().isEmpty ? S.required : null,
        ),
        const SizedBox(height: 16),
        const FieldLabel(S.fieldResidency),
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: true, label: Text(S.liveIn)),
            ButtonSegment(value: false, label: Text(S.notLiveIn)),
          ],
          selected: {_liveIn},
          onSelectionChanged: (s) => setState(() => _liveIn = s.first),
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
