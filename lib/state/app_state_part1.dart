part of 'app_state.dart';

extension AppStateMethodsPart1 on AppState {
  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void setCurrency(String curr) {
    _currency = curr;
    _saveState();
    notifyListeners();
  }

  void toggleDarkMode([bool? value]) {
    _isDarkMode = value ?? !_isDarkMode;
    darkModeNotifier.value = _isDarkMode;
    _saveState();
    notifyListeners();
  }

  void addTransaction(TransactionModel tx) {
    _transactions.insert(0, tx);

    // Update balances
    final accIndex = _accounts.indexWhere((a) => a.id == tx.accountId);
    if (accIndex != -1) {
      final acc = _accounts[accIndex];
      if (tx.type == TransactionType.expense || tx.type == TransactionType.transfer) {
        _accounts[accIndex] = acc.copyWith(balance: acc.balance - tx.amount);
      } else if (tx.type == TransactionType.income) {
        _accounts[accIndex] = acc.copyWith(balance: acc.balance + tx.amount);
      }
    }

    if (tx.type == TransactionType.transfer && tx.destinationAccountId != null) {
      final destIndex = _accounts.indexWhere((a) => a.id == tx.destinationAccountId);
      if (destIndex != -1) {
        final dest = _accounts[destIndex];
        _accounts[destIndex] = dest.copyWith(balance: dest.balance + tx.amount);
      }
    }

    _saveState();
    notifyListeners();
  }

  void deleteTransaction(String id) {
    final txIndex = _transactions.indexWhere((tx) => tx.id == id);
    if (txIndex != -1) {
      final tx = _transactions[txIndex];
      // Revert account balance
      final accIndex = _accounts.indexWhere((a) => a.id == tx.accountId);
      if (accIndex != -1) {
        final acc = _accounts[accIndex];
        if (tx.type == TransactionType.expense || tx.type == TransactionType.transfer) {
          _accounts[accIndex] = acc.copyWith(balance: acc.balance + tx.amount);
        } else if (tx.type == TransactionType.income) {
          _accounts[accIndex] = acc.copyWith(balance: acc.balance - tx.amount);
        }
      }

      if (tx.type == TransactionType.transfer && tx.destinationAccountId != null) {
        final destIndex = _accounts.indexWhere((a) => a.id == tx.destinationAccountId);
        if (destIndex != -1) {
          final dest = _accounts[destIndex];
          _accounts[destIndex] = dest.copyWith(balance: dest.balance - tx.amount);
        }
      }

      _lastDeletedBackup = [tx];
      _transactions.removeAt(txIndex);
      _saveState();
      notifyListeners();
    }
  }

  int clearAllTransactions({bool revertBalances = true}) {
    final count = _transactions.length;
    _lastDeletedBackup = List.from(_transactions);

    if (revertBalances) {
      for (final tx in _transactions) {
        final accIndex = _accounts.indexWhere((a) => a.id == tx.accountId);
        if (accIndex != -1) {
          final acc = _accounts[accIndex];
          if (tx.type == TransactionType.expense || tx.type == TransactionType.transfer) {
            _accounts[accIndex] = acc.copyWith(balance: acc.balance + tx.amount);
          } else if (tx.type == TransactionType.income) {
            _accounts[accIndex] = acc.copyWith(balance: acc.balance - tx.amount);
          }
        }

        if (tx.type == TransactionType.transfer && tx.destinationAccountId != null) {
          final destIndex = _accounts.indexWhere((a) => a.id == tx.destinationAccountId);
          if (destIndex != -1) {
            final dest = _accounts[destIndex];
            _accounts[destIndex] = dest.copyWith(balance: dest.balance - tx.amount);
          }
        }
      }
    }
    _transactions.clear();
    _saveState();
    notifyListeners();
    return count;
  }
}
