part of 'receipt_scanner_modal.dart';

extension ReceiptScannerModalStateMethodsPart1 on _ReceiptScannerModalState {
  void _onCapture(bool fromCamera) async {
    setState(() => _isScanning = true);
    final result = fromCamera
        ? await CameraCaptureService.instance.captureFromCamera()
        : await CameraCaptureService.instance.pickFromGallery();

    if (result == null) {
      setState(() => _isScanning = false);
      return;
    }

    setState(() {
      _imageBytes = result.bytes;
      _isScanning = true;
    });

    await Future.delayed(const Duration(milliseconds: 700));

    // OCR simulation from captured receipt
    final sampleText = '''INDOMARET POINT
2 x ROTI TAWAR 16.000
1 x SUSU ULTRA MILK 1L 21.500
1 x AIR MINERAL 5.000
TOTAL 42.500''';

    _ocrTextController.text = sampleText;
    _processReceiptText(sampleText);
  }

  void _processReceiptText(String raw) {
    final parsed = ReceiptParser.parse(raw);
    setState(() {
      _isScanning = false;
      _parsedReceipt = parsed;
      _selectedCategory = parsed.suggestedCategory;
    });
  }

  void _handleSave() {
    if (_parsedReceipt == null || !_parsedReceipt!.isValid) return;

    final receipt = _parsedReceipt!;
    final itemNotes = receipt.items.map((i) => '${i.quantity}x ${i.name}').join(', ');

    final newTx = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: TransactionType.expense,
      amount: receipt.total,
      accountId: _selectedAccountId,
      category: _selectedCategory,
      date: DateTime.now(),
      note: '${receipt.merchant}: $itemNotes',
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );

    widget.state.addTransaction(newTx);

    if (_speakOnSave) {
      final voiceText = VoiceService.instance.formatReceiptFeedback(
        merchant: receipt.merchant,
        total: receipt.total,
        itemCount: receipt.items.length,
      );
      VoiceService.instance.speak(voiceText);
    }

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Struk ${receipt.merchant} berhasil disimpan!'),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
