part of 'app_state.dart';

extension AppStateMethodsPart2 on AppState {
  int deleteTransactionsByDate(DateTime targetDate, {bool revertBalances = true}) {
    final toRemove = _transactions.where((tx) =>
      tx.date.year == targetDate.year &&
      tx.date.month == targetDate.month &&
      tx.date.day == targetDate.day
    ).toList();

    if (toRemove.isEmpty) return 0;
    _lastDeletedBackup = List.from(toRemove);

    if (revertBalances) {
      for (final tx in toRemove) {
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

    _transactions.removeWhere((tx) =>
      tx.date.year == targetDate.year &&
      tx.date.month == targetDate.month &&
      tx.date.day == targetDate.day
    );

    _saveState();
    notifyListeners();
    return toRemove.length;
  }

  int restoreLastDeletedTransactions({bool adjustBalances = true}) {
    List<TransactionModel> toRestore = [];
    if (_lastDeletedBackup.isNotEmpty) {
      toRestore = List.from(_lastDeletedBackup);
      _lastDeletedBackup.clear();
    } else if (_transactions.isEmpty) {
      toRestore = List.from(InitialData.transactions);
    }

    if (toRestore.isEmpty) return 0;

    final existingIds = _transactions.map((t) => t.id).toSet();
    final uniqueToRestore = toRestore.where((t) => !existingIds.contains(t.id)).toList();
    if (uniqueToRestore.isEmpty) return 0;

    if (adjustBalances) {
      for (final tx in uniqueToRestore) {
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
      }
    }

    _transactions.insertAll(0, uniqueToRestore);
    _saveState();
    notifyListeners();
    return uniqueToRestore.length;
  }

  void addAccount(AccountModel acc) {
    _accounts.add(acc);
    _saveState();
    notifyListeners();
  }

  void adjustAccountBalance(String id, double newBalance) {
    final idx = _accounts.indexWhere((a) => a.id == id);
    if (idx != -1) {
      _accounts[idx] = _accounts[idx].copyWith(balance: newBalance);
      _saveState();
      notifyListeners();
    }
  }

  bool deleteAccount(String id) {
    if (_accounts.length <= 1) return false;
    final initialCount = _accounts.length;
    _accounts.removeWhere((a) => a.id == id);
    if (_accounts.length < initialCount) {
      _saveState();
      notifyListeners();
      return true;
    }
    return false;
  }
}
