part of 'budgets_screen.dart';

extension BudgetsScreenStateMethodsPart1 on _BudgetsScreenState {
  void _openAddOrEditBudget(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AddBudgetDialog(
        currency: widget.state.currency,
        onSave: (bgt) => widget.state.addBudget(bgt),
      ),
    );
  }

  void _confirmDeleteBudget(BuildContext context, BudgetModel budget) {
    final isDark = widget.state.isDarkMode;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? AppTheme.darkBgElevated : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(isDark, 20)),
        title: Text(
          'Delete Budget',
          style: TextStyle(
            color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: Text(
          'Are you sure you want to delete the budget for ${budget.category} (${CurrencyFormatter.format(budget.monthlyLimit, currency: widget.state.currency)})?',
          style: TextStyle(
            color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              widget.state.deleteBudget(budget.id);
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.expense,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(isDark, 12)),
              elevation: 0,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Column(
      children: [
        // Skeleton Bar Illustration
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              _buildSkeletonRow(130, 70),
              const SizedBox(height: 12),
              _buildFullSkeletonBar(),
              const SizedBox(height: 18),
              _buildSkeletonRow(160, 70),
              const SizedBox(height: 12),
              _buildFullSkeletonBar(),
              const SizedBox(height: 18),
              _buildSkeletonRow(110, 70),
            ],
          ),
        ),
        const SizedBox(height: 48),

        const Text(
          'No budget yet',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Set a spending limit per category. Flow lets you know\nwhen you get close to it.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.subtle,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 28),
        ElevatedButton.icon(
          onPressed: () => _openAddOrEditBudget(context),
          icon: const Icon(Icons.add, size: 18, color: Colors.white),
          label: const Text(
            'Create a budget',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: AppTheme.borderRadius(widget.state.isDarkMode, 30),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
