import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flow/core/seed/initial_data.dart';
import 'package:flow/models/account_model.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/models/budget_model.dart';
import 'package:flow/models/debt_model.dart';
import 'package:flow/models/recurring_model.dart';
import 'package:flow/models/goal_model.dart';
part 'app_state_part1.dart';
part 'app_state_part2.dart';
part 'app_state_part3.dart';
part 'app_state_part4.dart';

class AppState extends ChangeNotifier {
  int _currentTabIndex = 0;
  String _currency = 'IDR';
  bool _isDarkMode = false;
  final ValueNotifier<bool> darkModeNotifier = ValueNotifier<bool>(false);

  Timer? _saveDebounceTimer;
  SharedPreferences? _cachedPrefs;

  List<AccountModel> _accounts = [];
  List<TransactionModel> _transactions = [];
  List<BudgetModel> _budgets = [];
  List<DebtModel> _debts = [];
  List<RecurringModel> _recurring = [];
  List<GoalModel> _goals = [];

  int get currentTabIndex => _currentTabIndex;
  String get currency => _currency;
  bool get isDarkMode => _isDarkMode;

  List<AccountModel> get accounts => _accounts;
  List<TransactionModel> get transactions => _transactions;
  List<BudgetModel> get budgets => _budgets;
  List<DebtModel> get debts => _debts;
  List<RecurringModel> get recurring => _recurring;
  List<GoalModel> get goals => _goals;

  List<TransactionModel> _lastDeletedBackup = [];
  List<TransactionModel> get lastDeletedBackup => _lastDeletedBackup;
  int get restorableCount => _lastDeletedBackup.isNotEmpty
      ? _lastDeletedBackup.length
      : (_transactions.isEmpty ? InitialData.transactions.length : 0);

  double get totalBalance => _accounts
      .where((a) => !a.isExcludedFromTotal)
      .fold(0.0, (sum, a) => sum + a.balance);

  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income && !t.excludeFromTotals)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == TransactionType.expense && !t.excludeFromTotals)
      .fold(0.0, (sum, t) => sum + t.amount);

  AppState() {
    _loadState();
  }

}
