import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/transactions/add_transaction_dialog.dart';
import 'package:flow/features/transactions/models/category_item_data.dart';
part 'choose_category_modal_choose_category_modal.dart';
part 'choose_category_modal_part1.dart';
part 'choose_category_modal_part2.dart';
part 'choose_category_modal_part3.dart';

class _ChooseCategoryModalState extends State<ChooseCategoryModal> {
  late TransactionType _activeTab;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _activeTab = widget.initialType;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.state.isDarkMode;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final maxHeight = MediaQuery.of(context).size.height * 0.88;

    final sheetRadius = AppTheme.verticalTop(isDark, 30);

    return ClipRRect(
      borderRadius: sheetRadius,
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        padding: EdgeInsets.fromLTRB(20, 10, 20, 24 + bottomInset),
        decoration: AppTheme.liquidGlassDecoration(
          isDark: isDark,
          borderRadius: sheetRadius,
          elevated: true,
        ),
          child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.darkBorderSubtle : const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Choose category',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A),
                  letterSpacing: -0.3,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  foregroundColor: const Color(0xFF2563EB),
                ),
                child: const Text(
                  'Manage',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSegmentedTabs(isDark),
          const SizedBox(height: 12),
          _buildSearchBar(isDark),
          const SizedBox(height: 14),
          Expanded(
            child: ListView(
              children: [
                if (_activeTab == TransactionType.expense && _searchQuery.isEmpty) ...[
                  _buildSectionHeader('Recently used', isDark),
                  const SizedBox(height: 10),
                  _buildRecentlyUsedRow(isDark),
                  const SizedBox(height: 18),
                ],
                _buildSectionHeader('All categories', isDark),
                const SizedBox(height: 10),
                ..._buildCategoryItems(isDark),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  }

}
