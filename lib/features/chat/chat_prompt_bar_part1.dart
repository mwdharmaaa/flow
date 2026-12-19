part of 'chat_prompt_bar.dart';

extension ChatPromptBarStateMethodsPart1 on _ChatPromptBarState {
  void _openChatModal([String? text]) {
    ChatAssistantModal.show(context, widget.state, initialText: text);
  }

  void _handleSubmit(String raw) {
    final text = raw.trim();
    if (text.isEmpty) {
      _openChatModal();
      return;
    }

    final results = NlpTransactionParser.parseAll(text);
    if (results.isNotEmpty) {
      final now = DateTime.now();
      for (var i = 0; i < results.length; i++) {
        final result = results[i];
        final accountId = widget.state.resolveOrCreateAccountId(result.walletName);
        final newTx = TransactionModel(
          id: '${now.millisecondsSinceEpoch}_$i',
          type: result.type,
          amount: result.amount,
          accountId: accountId,
          category: result.category,
          date: now,
          note: result.title,
          createdAt: now.millisecondsSinceEpoch + i,
        );
        widget.state.addTransaction(newTx);
      }

      _controller.clear();
      FocusScope.of(context).unfocus();

      final total = results.fold<double>(0.0, (sum, i) => sum + i.amount);
      final formattedTotal = CurrencyFormatter.format(total, currency: widget.state.currency);
      final msg = results.length == 1
          ? 'Tercatat: ${results.first.type == TransactionType.income ? "Pemasukan" : "Pengeluaran"} "${results.first.title}" ${CurrencyFormatter.format(results.first.amount, currency: widget.state.currency)} (${results.first.category})'
          : 'Tercatat ${results.length} transaksi ($formattedTotal)';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: AppTheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 3),
        ),
      );
    } else {
      _controller.clear();
      _openChatModal(text);
    }
  }
}
