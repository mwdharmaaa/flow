part of 'add_transaction_dialog.dart';

class AddTransactionDialog extends StatefulWidget {
  final List<AccountModel> accounts;
  final TransactionType initialType;
  final String? initialCategory;
  final Function(TransactionModel) onSave;
  final AppState? state;

  const AddTransactionDialog({
    super.key,
    required this.accounts,
    this.initialType = TransactionType.expense,
    this.initialCategory,
    required this.onSave,
    this.state,
  });

  static Future<void> show(
    BuildContext context, {
    required AppState state,
    TransactionType initialType = TransactionType.expense,
    String? initialCategory,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTransactionDialog(
        accounts: state.accounts,
        initialType: initialType,
        initialCategory: initialCategory,
        state: state,
        onSave: (tx) => state.addTransaction(tx),
      ),
    );
  }

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}
