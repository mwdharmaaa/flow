part of 'add_transaction_dialog.dart';

extension AddTransactionDialogStateMethodsPart1 on _AddTransactionDialogState {
  String _getDefaultCategory(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return 'Salary';
      case TransactionType.transfer:
        return 'Transfer';
      case TransactionType.expense:
      default:
        return 'Groceries';
    }
  }

  List<CategoryItemData> _getCategoriesForType(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return CategoryHierarchyData.incomeCategories;
      case TransactionType.transfer:
        return CategoryHierarchyData.transferCategories;
      case TransactionType.expense:
      default:
        return CategoryHierarchyData.expenseCategories;
    }
  }

  void _onKeypadTap(String key) {
    setState(() {
      if (key == 'C') {
        _amountText = '0';
      } else if (key == '⌫') {
        if (_amountText.length <= 1) {
          _amountText = '0';
        } else {
          _amountText = _amountText.substring(0, _amountText.length - 1);
        }
      } else if (key == '00') {
        if (_amountText != '0' && !_isOperatorLast()) _amountText += '00';
      } else if (key == '000') {
        if (_amountText != '0' && !_isOperatorLast()) _amountText += '000';
      } else if (key == '0') {
        if (_amountText != '0' && !_isOperatorLast()) _amountText += '0';
      } else if (RegExp(r'^[1-9]$').hasMatch(key)) {
        if (_amountText == '0') {
          _amountText = key;
        } else {
          _amountText += key;
        }
      } else if (['+', '-', '×', '÷'].contains(key)) {
        if (_isOperatorLast()) {
          _amountText = _amountText.substring(0, _amountText.length - 1) + key;
        } else {
          _calculateResult();
          _amountText += key;
        }
      } else if (key == '=') {
        _calculateResult();
      } else if (key == 'OK') {
        _calculateResult();
        _submit();
      }
    });
  }

  bool _isOperatorLast() {
    if (_amountText.isEmpty) return false;
    final last = _amountText[_amountText.length - 1];
    return ['+', '-', '×', '÷'].contains(last);
  }

  void _calculateResult() {
    try {
      final match = RegExp(r'^(\d+(?:\.\d+)?)\s*([+\-×÷])\s*(\d+(?:\.\d+)?)$').firstMatch(_amountText);
      if (match != null) {
        final a = double.parse(match.group(1)!);
        final op = match.group(2)!;
        final b = double.parse(match.group(3)!);
        double res = a;
        if (op == '+') res = a + b;
        if (op == '-') res = a - b;
        if (op == '×') res = a * b;
        if (op == '÷') res = b != 0 ? a / b : a;

        if (res == res.roundToDouble()) {
          _amountText = res.toInt().toString();
        } else {
          _amountText = res.toStringAsFixed(2);
        }
      }
    } catch (_) {}
  }

  double _getCalculatedAmount() {
    _calculateResult();
    return CurrencyFormatter.parseAmount(
      _amountText,
      currency: widget.state?.currency ?? 'IDR',
    );
  }

  void _submit() {
    final amount = _getCalculatedAmount();
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an amount')),
      );
      return;
    }
    if (_selectedAccountId == null || _selectedAccountId!.isEmpty) {
      _openWalletPicker();
      return;
    }

    final tx = TransactionModel(
      id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
      type: _type,
      amount: amount,
      accountId: _selectedAccountId!,
      destinationAccountId: _type == TransactionType.transfer ? _selectedDestAccountId : null,
      category: _type == TransactionType.transfer ? 'Transfer' : _selectedCategory,
      date: _selectedDate,
      note: _noteController.text.trim(),
      createdAt: DateTime.now().millisecondsSinceEpoch,
      excludeFromTotals: _excludeFromTotals,
    );

    widget.onSave(tx);
    Navigator.of(context).pop();
  }
}
