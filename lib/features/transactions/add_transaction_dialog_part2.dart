part of 'add_transaction_dialog.dart';

extension AddTransactionDialogStateMethodsPart2 on _AddTransactionDialogState {
  void _saveAndAddAnother() {
    final amount = _getCalculatedAmount();
    if (amount <= 0) return;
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
    setState(() {
      _amountText = '0';
      _noteController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Transaction saved'), duration: Duration(seconds: 1)),
    );
  }

  void _openWalletPicker() async {
    final selected = await TransactionWalletSheet.show(
      context,
      accounts: widget.accounts,
      selectedAccountId: _selectedAccountId,
      isDark: widget.state?.isDarkMode ?? false,
    );
    if (selected != null) {
      setState(() => _selectedAccountId = selected.id);
    }
  }

  void _openDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _openAllCategories() {
    if (widget.state == null) return;
    ChooseCategoryModal.show(
      context,
      widget.state!,
      initialType: _type,
      onCategoryPicked: (cat) => setState(() => _selectedCategory = cat),
    );
  }

  Widget _buildTopBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkBgElevated : const Color(0xFFEFF6FF),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.close_rounded, size: 20),
              color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A),
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Text(
            'Log transaction',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _buildSegmentedTabs(bool isDark) {
    final containerBg = isDark ? AppTheme.darkBgElevated : const Color(0xFFEAF1FB);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: AppTheme.borderRadius(isDark, 24),
      ),
      child: Row(
        children: [
          _buildTabItem(TransactionType.expense, 'Expense', isDark),
          _buildTabItem(TransactionType.income, 'Income', isDark),
          _buildTabItem(TransactionType.transfer, 'Transfer', isDark),
        ],
      ),
    );
  }
}
