import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/core/widgets/currency_picker_modal.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/models/account_model.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/receipt/receipt_scanner_modal.dart';
import 'package:flow/features/transactions/choose_category_modal.dart';
import 'package:flow/features/transactions/models/category_item_data.dart';
import 'package:flow/features/transactions/widgets/transaction_amount_display.dart';
import 'package:flow/features/transactions/widgets/transaction_calculator_keypad.dart';
import 'package:flow/features/transactions/widgets/transaction_category_chips.dart';
import 'package:flow/features/transactions/widgets/transaction_detail_rows.dart';
import 'package:flow/features/transactions/widgets/transaction_wallet_sheet.dart';
part 'add_transaction_dialog_add_transaction_dialog.dart';
part 'add_transaction_dialog_part1.dart';
part 'add_transaction_dialog_part2.dart';
part 'add_transaction_dialog_part3.dart';

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  late TransactionType _type;
  String _amountText = '0';
  final TextEditingController _noteController = TextEditingController();

  String? _selectedAccountId;
  String? _selectedDestAccountId;
  late String _selectedCategory;
  DateTime _selectedDate = DateTime.now();
  bool _excludeFromTotals = false;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _selectedCategory = widget.initialCategory ?? _getDefaultCategory(_type);
    if (widget.accounts.isNotEmpty) {
      _selectedAccountId = widget.accounts.first.id;
      if (widget.accounts.length > 1) {
        _selectedDestAccountId = widget.accounts[1].id;
      }
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.state?.isDarkMode ?? false;
    final currentAccount = widget.accounts.where((a) => a.id == _selectedAccountId).firstOrNull;
    final categories = _getCategoriesForType(_type);
    final maxHeight = MediaQuery.of(context).size.height * 0.95;

    final sheetRadius = AppTheme.verticalTop(isDark, 28);

    return ClipRRect(
      borderRadius: sheetRadius,
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: AppTheme.liquidGlassDecoration(
          isDark: isDark,
          borderRadius: sheetRadius,
          elevated: true,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              _buildTopBar(isDark),
              _buildSegmentedTabs(isDark),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      TransactionAmountDisplay(
                        amountText: _amountText,
                        categoryName: _selectedCategory,
                        isDark: isDark,
                        currency: widget.state?.currency ?? 'IDR',
                        onCurrencyTap: widget.state != null
                            ? () => CurrencyPickerModal.show(context, widget.state!)
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TransactionCategoryChips(
                        selectedCategory: _selectedCategory,
                        categories: categories,
                        onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
                        onAllTap: _openAllCategories,
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                      TransactionDetailRows(
                        walletName: currentAccount?.name,
                        date: _selectedDate,
                        noteController: _noteController,
                        excludeFromTotals: _excludeFromTotals,
                        onChooseWalletTap: _openWalletPicker,
                        onChooseDateTap: _openDatePicker,
                        onReceiptTap: () {
                          if (widget.state != null) {
                            ReceiptScannerModal.show(context, widget.state!);
                          }
                        },
                        onExcludeChanged: (val) => setState(() => _excludeFromTotals = val),
                        isDark: isDark,
                      ),
                      _buildActionButtons(isDark),
                    ],
                  ),
                ),
              ),
              TransactionCalculatorKeypad(
                onKeyTap: _onKeypadTap,
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

}
