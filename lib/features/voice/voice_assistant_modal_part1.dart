part of 'voice_assistant_modal.dart';

extension VoiceAssistantModalStateMethodsPart1 on _VoiceAssistantModalState {
  void _toggleListening([String? presetVoice]) {
    if (presetVoice != null) {
      SpeechRecognitionService.instance.stopListening();
      setState(() {
        _isListening = false;
        _transcriptController.text = presetVoice;
      });
      _processTranscript(presetVoice);
      return;
    }

    if (_isListening) {
      SpeechRecognitionService.instance.stopListening();
      setState(() => _isListening = false);
      if (_transcriptController.text.isNotEmpty &&
          !_transcriptController.text.startsWith('Mendengarkan')) {
        final normalized = NlpTransactionParser.phoneticNormalize(_transcriptController.text);
        if (normalized != _transcriptController.text) {
          _transcriptController.text = normalized;
        }
        _processTranscript(normalized);
      }
      return;
    }

    setState(() {
      _isListening = true;
      _transcriptController.text = 'Mendengarkan... Silakan bicara';
    });

    SpeechRecognitionService.instance.startListening(
      onResult: (text, isFinal) {
        if (!mounted) return;
        final normalizedText = NlpTransactionParser.phoneticNormalize(text);
        setState(() {
          _transcriptController.text = normalizedText;
        });
        _processTranscript(normalizedText);
      },
      onError: (err) {
        if (!mounted) return;
        setState(() => _isListening = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err),
            backgroundColor: AppTheme.expense,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      onDone: () {
        if (!mounted) return;
        if (_isListening) {
          setState(() => _isListening = false);
          if (_transcriptController.text.isNotEmpty &&
              !_transcriptController.text.startsWith('Mendengarkan')) {
            final normalized = NlpTransactionParser.phoneticNormalize(_transcriptController.text);
            if (normalized != _transcriptController.text) {
              _transcriptController.text = normalized;
            }
            _processTranscript(normalized);
          }
        }
      },
    );
  }

  void _processTranscript(String text) {
    final cmd = VoiceCommandParser.parse(text);
    if (cmd.isCommand) {
      setState(() {
        _detectedCommand = cmd;
        _parsedResults = [];
      });
      return;
    }

    final results = NlpTransactionParser.parseAll(text);
    setState(() {
      _detectedCommand = VoiceCommandResult.notACommand;
      _parsedResults = results;
    });
  }

  void _removeItem(int index) {
    setState(() {
      _parsedResults.removeAt(index);
    });
  }

  void _saveTransactions() {
    if (_parsedResults.isEmpty) return;

    final now = DateTime.now();
    for (var i = 0; i < _parsedResults.length; i++) {
      final res = _parsedResults[i];
      final accountId = widget.state.resolveOrCreateAccountId(res.walletName);
      final tx = TransactionModel(
        id: '${now.millisecondsSinceEpoch}_$i',
        type: res.type,
        amount: res.amount,
        accountId: accountId,
        category: res.category,
        date: now,
        note: res.title,
        createdAt: now.millisecondsSinceEpoch + i,
      );
      widget.state.addTransaction(tx);
    }

    if (_speakResponse) {
      final feedback = VoiceService.instance.formatMultipleTransactionsFeedback(_parsedResults);
      VoiceService.instance.speak(feedback);
    }

    Navigator.of(context).pop();

    final total = _parsedResults.fold<double>(0.0, (sum, i) => sum + i.amount);
    final summaryText = _parsedResults.length == 1
        ? 'Tercatat: ${_parsedResults.first.title} ${CurrencyFormatter.format(_parsedResults.first.amount, currency: widget.state.currency)}'
        : 'Tercatat ${_parsedResults.length} transaksi (${CurrencyFormatter.format(total, currency: widget.state.currency)})';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(summaryText),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
