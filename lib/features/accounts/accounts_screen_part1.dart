part of 'accounts_screen.dart';

extension AccountsScreenMethodsPart1 on AccountsScreen {
  IconData _getAccountIcon(String type) {
    switch (type) {
      case 'bank':
        return Icons.account_balance_outlined;
      case 'ewallet':
        return Icons.phone_android_outlined;
      case 'investment':
        return Icons.savings_outlined;
      default:
        return Icons.account_balance_wallet_outlined;
    }
  }

  void _confirmDeleteAccount(BuildContext context, dynamic acc) {
    if (state.accounts.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cannot delete the only wallet. At least one wallet is required.'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => DeleteAccountDialog(
        account: acc,
        currency: state.currency,
        onConfirm: () {
          final ok = state.deleteAccount(acc.id);
          if (ok) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Wallet "${acc.name}" deleted'),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
      ),
    );
  }
}
