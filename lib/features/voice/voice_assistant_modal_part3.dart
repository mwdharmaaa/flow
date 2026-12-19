part of 'voice_assistant_modal.dart';

extension VoiceAssistantModalStateMethodsPart3 on _VoiceAssistantModalState {
  void _executeRestore() {
    final restoredCount = widget.state.restoreLastDeletedTransactions();
    Navigator.of(context).pop();

    if (_speakResponse) {
      VoiceService.instance.speak(VoiceService.instance.formatRestoreFeedback(restoredCount));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$restoredCount riwayat transaksi berhasil dipulihkan.'),
        backgroundColor: AppTheme.income,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _executeDeleteAll() {
    final deletedCount = widget.state.clearAllTransactions();
    Navigator.of(context).pop();

    if (_speakResponse) {
      VoiceService.instance.speak(VoiceService.instance.formatDeleteAllFeedback(deletedCount));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$deletedCount riwayat transaksi berhasil dihapus.'),
        backgroundColor: AppTheme.expense,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _executeDeleteByDate(DateTime targetDate) {
    final deletedCount = widget.state.deleteTransactionsByDate(targetDate);
    final dateLabel = VoiceCommandParser.formatDate(targetDate);
    Navigator.of(context).pop();

    if (_speakResponse) {
      VoiceService.instance.speak(VoiceService.instance.formatDeleteByDateFeedback(dateLabel, deletedCount));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$deletedCount riwayat transaksi pada $dateLabel berhasil dihapus.'),
        backgroundColor: AppTheme.expense,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _executeAddBudget() {
    final amount = _detectedCommand.targetAmount ?? 0.0;
    final wallet = _detectedCommand.targetWallet;
    final category = _detectedCommand.targetCategory ?? 'General';
    final targetLabel = wallet != null ? 'wallet $wallet' : 'kategori $category';

    if (amount <= 0) return;

    if (wallet != null) {
      final accountId = widget.state.resolveOrCreateAccountId(wallet);
      final acc = widget.state.accounts.firstWhere((a) => a.id == accountId);
      widget.state.adjustAccountBalance(accountId, acc.balance + amount);
      widget.state.addOrUpdateBudget(wallet, amount);
    } else {
      widget.state.addOrUpdateBudget(category, amount);
    }

    Navigator.of(context).pop();

    if (_speakResponse) {
      VoiceService.instance.speak(
        VoiceService.instance.formatAddBudgetFeedback(
          targetLabel: targetLabel,
          amount: amount,
        ),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Budget $targetLabel sebesar ${CurrencyFormatter.format(amount, currency: widget.state.currency)} berhasil ditambahkan.'),
        backgroundColor: AppTheme.income,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
