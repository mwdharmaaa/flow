part of 'goals_screen.dart';

extension GoalsScreenMethodsPart1 on GoalsScreen {
  void _promptTopUp(BuildContext context, String goalId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: state.isDarkMode ? AppTheme.darkBgElevated : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(state.isDarkMode, 20)),
        title: Text('Add Savings', style: TextStyle(color: state.isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [ThousandsSeparatorInputFormatter(currency: state.currency)],
          style: TextStyle(color: state.isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            labelText: 'Deposit Amount',
            prefixText: '${CurrencyFormatter.getSymbol(state.currency)} ',
            labelStyle: const TextStyle(color: AppTheme.subtle),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppTheme.subtle)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, elevation: 0),
            onPressed: () {
              final val = CurrencyFormatter.parseAmount(controller.text, currency: state.currency);
              if (val > 0) {
                state.updateGoalSavedAmount(goalId, val);
              }
              Navigator.pop(context);
            },
            child: const Text('Deposit', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
