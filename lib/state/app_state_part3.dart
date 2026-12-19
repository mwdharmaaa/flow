part of 'app_state.dart';

extension AppStateMethodsPart3 on AppState {
  String resolveOrCreateAccountId(String? walletName) {
    if (walletName == null || walletName.trim().isEmpty) {
      return _accounts.isNotEmpty ? _accounts.first.id : 'acc_cash';
    }
    final normalized = walletName.trim().toLowerCase();
    final existing = _accounts.cast<AccountModel?>().firstWhere(
      (a) => a?.name.trim().toLowerCase() == normalized,
      orElse: () => null,
    );
    if (existing != null) {
      return existing.id;
    }
    final newAcc = AccountModel(
      id: 'acc_${DateTime.now().millisecondsSinceEpoch}_${walletName.hashCode.abs() % 1000}',
      name: walletName.trim(),
      type: 'Wallet',
      balance: 0.0,
      colorValue: 0xFF1D61E0,
    );
    addAccount(newAcc);
    return newAcc.id;
  }

  void addBudget(BudgetModel bgt) {
    _budgets.add(bgt);
    _saveState();
    notifyListeners();
  }

  void addOrUpdateBudget(String category, double amount) {
    final idx = _budgets.indexWhere((b) => b.category.toLowerCase() == category.toLowerCase());
    if (idx != -1) {
      final existing = _budgets[idx];
      _budgets[idx] = existing.copyWith(monthlyLimit: existing.monthlyLimit + amount);
    } else {
      _budgets.add(BudgetModel(
        id: 'bgt_${DateTime.now().millisecondsSinceEpoch}',
        category: category,
        monthlyLimit: amount,
        spent: 0.0,
        colorValue: 0xFF1D61E0,
      ));
    }
    _saveState();
    notifyListeners();
  }

  void deleteBudget(String id) {
    _budgets.removeWhere((b) => b.id == id);
    _saveState();
    notifyListeners();
  }

  void resetAllFinancialData() {
    _transactions = [];
    _budgets = [];
    _debts = [];
    _recurring = [];
    _goals = [];
    _accounts = _accounts.map((a) => a.copyWith(balance: 0.0)).toList();
    _saveState();
    notifyListeners();
  }

  void addDebt(DebtModel debt) {
    _debts.insert(0, debt);
    _saveState();
    notifyListeners();
  }

  void settleDebt(String id) {
    final idx = _debts.indexWhere((d) => d.id == id);
    if (idx != -1) {
      _debts[idx] = _debts[idx].copyWith(isSettled: true, remainingAmount: 0);
      _saveState();
      notifyListeners();
    }
  }

  void addRecurring(RecurringModel rec) {
    _recurring.add(rec);
    _saveState();
    notifyListeners();
  }

  void toggleRecurring(String id) {
    final idx = _recurring.indexWhere((r) => r.id == id);
    if (idx != -1) {
      _recurring[idx] = _recurring[idx].copyWith(isActive: !_recurring[idx].isActive);
      _saveState();
      notifyListeners();
    }
  }

  void addGoal(GoalModel goal) {
    _goals.add(goal);
    _saveState();
    notifyListeners();
  }

  void updateGoalSavedAmount(String id, double deltaAmount) {
    final idx = _goals.indexWhere((g) => g.id == id);
    if (idx != -1) {
      final updated = (_goals[idx].savedAmount + deltaAmount).clamp(0.0, double.infinity);
      _goals[idx] = _goals[idx].copyWith(savedAmount: updated);
      _saveState();
      notifyListeners();
    }
  }

  void deleteGoal(String id) {
    _goals.removeWhere((g) => g.id == id);
    _saveState();
    notifyListeners();
  }
}
