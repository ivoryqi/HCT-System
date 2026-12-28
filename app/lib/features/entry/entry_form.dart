import 'package:flutter/material.dart';

import '../../app/strings.dart';
import '../../app/theme/tokens.dart';

/// The frame every entry form shares: the same header, the same label,
/// the same submit button and the same disabled-while-saving behaviour.
class EntryFormScaffold extends StatelessWidget {
  const EntryFormScaffold({
    super.key,
    required this.title,
    required this.formKey,
    required this.children,
    required this.submitLabel,
    required this.onSubmit,
    this.saving = false,
  });

  final String title;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final String submitLabel;
  final VoidCallback onSubmit;
  final bool saving;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          title,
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
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(HctTokens.pagePadding),
          children: [
            ...children,
            const SizedBox(height: 24),
            FilledButton(
              onPressed: saving ? null : onSubmit,
              child: Text(saving ? '...' : submitLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: context.colors.muted,
        ),
      ),
    );
  }
}

/// The one place a phone number and a national ID are checked, so the two
/// forms cannot disagree about what a valid number is.
String? validatePhone(String? value) {
  final digits = (value ?? '').trim();
  if (digits.isEmpty) return S.required;
  if (digits.length != 11 || !digits.startsWith('01')) return S.phoneInvalid;
  return null;
}

String? validateNationalId(String? value) {
  final digits = (value ?? '').trim();
  if (digits.isEmpty) return S.required;
  if (digits.length != 14) return S.nationalIdInvalid;
  return null;
}

String? validateName(String? value) {
  final name = (value ?? '').trim();
  if (name.isEmpty) return S.required;
  if (name.length < 3) return S.nameTooShort;
  return null;
}
