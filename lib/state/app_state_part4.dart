part of 'app_state.dart';

extension AppStateMethodsPart4 on AppState {
  void resetToDefaults() {
    _accounts = InitialData.accounts;
    _transactions = InitialData.transactions;
    _budgets = InitialData.budgets;
    _debts = InitialData.debts;
    _recurring = InitialData.recurring;
    _goals = [];
    _saveState();
    notifyListeners();
  }

  Future<void> _loadState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey('flow_v3_zero_reset')) {
        await prefs.clear();
        await prefs.setBool('flow_v3_zero_reset', true);
        resetToDefaults();
        return;
      }
      final accJson = prefs.getString('flow_accounts');
      if (accJson != null) {
        final List list = jsonDecode(accJson);
        _accounts = list.map((e) => AccountModel.fromJson(e)).toList();
      } else {
        _accounts = InitialData.accounts;
      }

      final txJson = prefs.getString('flow_transactions');
      if (txJson != null) {
        final List list = jsonDecode(txJson);
        _transactions = list.map((e) => TransactionModel.fromJson(e)).toList();
      } else {
        _transactions = InitialData.transactions;
      }

      final bgtJson = prefs.getString('flow_budgets');
      if (bgtJson != null) {
        final List list = jsonDecode(bgtJson);
        _budgets = list.map((e) => BudgetModel.fromJson(e)).toList();
      } else {
        _budgets = InitialData.budgets;
      }

      final debtJson = prefs.getString('flow_debts');
      if (debtJson != null) {
        final List list = jsonDecode(debtJson);
        _debts = list.map((e) => DebtModel.fromJson(e)).toList();
      } else {
        _debts = InitialData.debts;
      }

      final recJson = prefs.getString('flow_recurring');
      if (recJson != null) {
        final List list = jsonDecode(recJson);
        _recurring = list.map((e) => RecurringModel.fromJson(e)).toList();
      } else {
        _recurring = InitialData.recurring;
      }

      final goalJson = prefs.getString('flow_goals');
      if (goalJson != null) {
        final List list = jsonDecode(goalJson);
        _goals = list.map((e) => GoalModel.fromJson(e)).toList();
      } else {
        _goals = [];
      }

      _currency = prefs.getString('flow_currency') ?? 'IDR';
      _isDarkMode = prefs.getBool('flow_dark_mode') ?? false;
      darkModeNotifier.value = _isDarkMode;
      notifyListeners();
    } catch (_) {
      resetToDefaults();
    }
  }

  void _saveState() {
    _saveDebounceTimer?.cancel();
    _saveDebounceTimer = Timer(const Duration(milliseconds: 250), _persistState);
  }

  Future<void> _persistState() async {
    try {
      final prefs = _cachedPrefs ??= await SharedPreferences.getInstance();
      await Future.wait([
        prefs.setString('flow_accounts', jsonEncode(_accounts.map((e) => e.toJson()).toList())),
        prefs.setString('flow_transactions', jsonEncode(_transactions.map((e) => e.toJson()).toList())),
        prefs.setString('flow_budgets', jsonEncode(_budgets.map((e) => e.toJson()).toList())),
        prefs.setString('flow_debts', jsonEncode(_debts.map((e) => e.toJson()).toList())),
        prefs.setString('flow_recurring', jsonEncode(_recurring.map((e) => e.toJson()).toList())),
        prefs.setString('flow_goals', jsonEncode(_goals.map((e) => e.toJson()).toList())),
        prefs.setString('flow_currency', _currency),
        prefs.setBool('flow_dark_mode', _isDarkMode),
      ]);
    } catch (_) {}
  }
}
