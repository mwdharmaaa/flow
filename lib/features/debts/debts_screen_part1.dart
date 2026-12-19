part of 'debts_screen.dart';

extension DebtsScreenMethodsPart1 on DebtsScreen {
  void _openAddDebtDialog(BuildContext context) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    final noteController = TextEditingController();
    String type = 'receivable';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => Dialog(
          backgroundColor: state.isDarkMode ? AppTheme.darkBgElevated : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(state.isDarkMode, 24)),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Log Debt / Loan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: state.isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => type = 'receivable'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: type == 'receivable' ? AppTheme.income.withValues(alpha: 0.12) : (state.isDarkMode ? AppTheme.darkBgSurface : const Color(0xFFF6F9FD)),
                            borderRadius: AppTheme.borderRadius(state.isDarkMode, 10),
                            border: Border.all(color: type == 'receivable' ? AppTheme.income : (state.isDarkMode ? AppTheme.darkBorderSubtle : AppTheme.border)),
                          ),
                          alignment: Alignment.center,
                          child: Text('Lent to (Owed)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: type == 'receivable' ? AppTheme.income : AppTheme.subtle)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => type = 'payable'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: type == 'payable' ? AppTheme.expense.withValues(alpha: 0.12) : (state.isDarkMode ? AppTheme.darkBgSurface : const Color(0xFFF6F9FD)),
                            borderRadius: AppTheme.borderRadius(state.isDarkMode, 10),
                            border: Border.all(color: type == 'payable' ? AppTheme.expense : (state.isDarkMode ? AppTheme.darkBorderSubtle : AppTheme.border)),
                          ),
                          alignment: Alignment.center,
                          child: Text('Borrowed', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: type == 'payable' ? AppTheme.expense : AppTheme.subtle)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameController,
                  style: const TextStyle(color: AppTheme.textPrimary),
                  decoration: const InputDecoration(labelText: 'Contact / Person Name', filled: true, fillColor: Color(0xFFF6F9FD)),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [ThousandsSeparatorInputFormatter(currency: state.currency)],
                  style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: 'Amount (${CurrencyFormatter.getSymbol(state.currency)})',
                    prefixText: '${CurrencyFormatter.getSymbol(state.currency)} ',
                    filled: true,
                    fillColor: const Color(0xFFF6F9FD),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteController,
                  style: const TextStyle(color: AppTheme.textPrimary),
                  decoration: const InputDecoration(labelText: 'Note (Optional)', filled: true, fillColor: Color(0xFFF6F9FD)),
                ),
                const SizedBox(height: 22),
                ElevatedButton(
                  onPressed: () {
                    final amount = CurrencyFormatter.parseAmount(amountController.text, currency: state.currency);
                    if (nameController.text.trim().isEmpty || amount <= 0) return;
                    state.addDebt(DebtModel(
                      id: 'debt_${DateTime.now().millisecondsSinceEpoch}',
                      type: type,
                      personName: nameController.text.trim(),
                      amount: amount,
                      remainingAmount: amount,
                      dueDate: DateTime.now().add(const Duration(days: 14)),
                      note: noteController.text.trim(),
                    ));
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 0),
                  child: const Text('Save Record', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
