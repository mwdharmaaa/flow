part of 'choose_category_modal.dart';

extension ChooseCategoryModalStateMethodsPart1 on _ChooseCategoryModalState {
  void _onCategorySelected(TransactionType type, String category) {
    Navigator.of(context).pop();
    if (widget.onCategoryPicked != null) {
      widget.onCategoryPicked!(category);
      return;
    }
    AddTransactionDialog.show(
      context,
      state: widget.state,
      initialType: type,
      initialCategory: category,
    );
  }

  List<CategoryItemData> _getFilteredCategories() {
    List<CategoryItemData> base;
    switch (_activeTab) {
      case TransactionType.income:
        base = CategoryHierarchyData.incomeCategories;
        break;
      case TransactionType.transfer:
        base = CategoryHierarchyData.transferCategories;
        break;
      case TransactionType.expense:
      default:
        base = CategoryHierarchyData.expenseCategories;
        break;
    }

    if (_searchQuery.isEmpty) return base;

    final q = _searchQuery.toLowerCase();
    return base.where((cat) {
      final nameMatches = cat.name.toLowerCase().contains(q);
      final subMatches = cat.subCategories.any((s) => s.name.toLowerCase().contains(q));
      return nameMatches || subMatches;
    }).toList();
  }

  Widget _buildSegmentedTabs(bool isDark) {
    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkBgElevated : const Color(0xFFF1F5F9),
        borderRadius: AppTheme.borderRadius(isDark, 16),
      ),
      child: Row(
        children: [
          _buildTabItem('Expense', TransactionType.expense, isDark),
          _buildTabItem('Income', TransactionType.income, isDark),
          _buildTabItem('Transfer', TransactionType.transfer, isDark),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, TransactionType type, bool isDark) {
    final isSelected = _activeTab == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? AppTheme.darkBgBase : Colors.white)
                : Colors.transparent,
            borderRadius: AppTheme.borderRadius(isDark, 12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? (isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A))
                  : (isDark ? AppTheme.darkTextSecondary : const Color(0xFF64748B)),
            ),
          ),
        ),
      ),
    );
  }
}
