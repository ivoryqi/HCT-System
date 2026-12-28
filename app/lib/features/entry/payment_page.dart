import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../app/format/hct_format.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';

enum PaymentMethod { cash, wallet, bank }

/// A payment on a contract. Validation is local and loud; the write
/// goes to the repository when the project is wired, and the audit row
/// is written by the trigger either way.
class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  final _contract = TextEditingController();
  final _amount = TextEditingController();
  final _note = TextEditingController();

  PaymentMethod _method = PaymentMethod.cash;
  DateTime _date = DateTime(2026, 12, 27);
  bool _saving = false;

  @override
  void dispose() {
    _contract.dispose();
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          S.paymentTitle,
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
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(HctTokens.pagePadding),
          children: [
            _Label(S.contractNumber),
            TextFormField(
              controller: _contract,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.start,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(8),
              ],
              decoration: const InputDecoration(hintText: '1042'),
              validator: (value) =>
                  (value == null || value.trim().isEmpty) ? S.required : null,
            ),
            const SizedBox(height: 16),
            _Label(S.amount),
            TextFormField(
              controller: _amount,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.start,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(7),
              ],
              decoration: InputDecoration(
                hintText: '1500',
                suffixText: S.currencyShort,
              ),
              validator: (value) {
                final amount = int.tryParse(value ?? '');
                if (amount == null || amount <= 0) return S.amountInvalid;
                if (amount > 200000) return S.amountTooLarge;
                return null;
              },
            ),
            const SizedBox(height: 16),
            _Label(S.method),
            SegmentedButton<PaymentMethod>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: PaymentMethod.cash, label: Text(S.methodCash)),
                ButtonSegment(value: PaymentMethod.wallet, label: Text(S.methodWallet)),
                ButtonSegment(value: PaymentMethod.bank, label: Text(S.methodBank)),
              ],
              selected: {_method},
              onSelectionChanged: (selection) =>
                  setState(() => _method = selection.first),
            ),
            const SizedBox(height: 16),
            _Label(S.paymentDate),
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
            _Label(S.note),
            TextFormField(
              controller: _note,
              textAlign: TextAlign.start,
              maxLines: 2,
              decoration: const InputDecoration(hintText: S.noteOptional),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? '...' : S.savePayment),
            ),
          ],
        ),
      ),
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
    // The write goes here once the project is wired:
    //   final failure = await ref.read(paymentsRepositoryProvider)
    //       .create(...);
    // The audit row is written by the trigger, not by this screen, and
    // the button stays disabled until the call returns.
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${S.paymentSaved} · ${HctFormat.money(int.parse(_amount.text))}',
        ),
      ),
    );
    context.pop();
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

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
