part of 'add_account_dialog.dart';

extension AddAccountDialogStateMethodsPart1 on _AddAccountDialogState {
  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    final balance = CurrencyFormatter.parseAmount(_balanceController.text, currency: widget.currency);

    final acc = AccountModel(
      id: 'acc_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      type: _type,
      balance: balance,
      colorValue: _colorValue,
    );

    widget.onSave(acc);
    Navigator.of(context).pop();
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: AppTheme.subtle, fontSize: 12),
      filled: true,
      fillColor: const Color(0xFFF6F9FD),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.border)),
    );
  }
}
