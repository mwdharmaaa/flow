part of 'add_account_dialog.dart';

class AddAccountDialog extends StatefulWidget {
  final Function(AccountModel) onSave;
  final String currency;

  const AddAccountDialog({
    super.key,
    required this.onSave,
    this.currency = 'IDR',
  });

  @override
  State<AddAccountDialog> createState() => _AddAccountDialogState();
}
