part of 'chat_assistant_modal.dart';

extension ChatAssistantModalStateMethodsPart1 on _ChatAssistantModalState {
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend(String input) {
    final text = input.trim();
    if (text.isEmpty) return;

    _controller.clear();
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true, timestamp: DateTime.now()));
    });
    _scrollToBottom();

    final results = NlpTransactionParser.parseAll(text);
    if (results.isNotEmpty) {
      final now = DateTime.now();
      for (var i = 0; i < results.length; i++) {
        final res = results[i];
        final accountId = widget.state.resolveOrCreateAccountId(res.walletName);
        final newTx = TransactionModel(
          id: '${now.millisecondsSinceEpoch}_$i',
          type: res.type,
          amount: res.amount,
          accountId: accountId,
          category: res.category,
          date: now,
          note: res.title,
          createdAt: now.millisecondsSinceEpoch + i,
        );
        widget.state.addTransaction(newTx);
      }

      final total = results.fold<double>(0.0, (sum, i) => sum + i.amount);
      final formattedTotal = CurrencyFormatter.format(total, currency: widget.state.currency);
      final textResponse = results.length == 1
          ? 'Tercatat: ${results.first.type == TransactionType.income ? "Pemasukan" : "Pengeluaran"} "${results.first.title}" sebesar ${CurrencyFormatter.format(results.first.amount, currency: widget.state.currency)} (${results.first.category}) berhasil disimpan.'
          : 'Tercatat ${results.length} transaksi sebesar $formattedTotal berhasil disimpan (${results.map((e) => "${e.title} ${CurrencyFormatter.format(e.amount, currency: widget.state.currency)}").join(", ")}).';

      setState(() {
        _messages.add(
          ChatMessage(
            text: textResponse,
            isUser: false,
            timestamp: DateTime.now(),
            parsedResult: results.first,
          ),
        );
      });

      if (_isVoiceOutputEnabled) {
        final speech = VoiceService.instance.formatMultipleTransactionsFeedback(results);
        VoiceService.instance.speak(speech);
      }
    } else {
      setState(() {
        _messages.add(
          ChatMessage(
            text: 'Format belum dikenali. Coba sertakan nama transaksi dan nominal, misalnya "kopi 18k" atau "bensin 20rb".',
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });
    }
    _scrollToBottom();
  }
}
