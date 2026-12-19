part of 'dashboard_summary.dart';

extension DashboardSummaryMethodsPart1 on DashboardSummary {
  void _confirmDeleteTransaction(BuildContext context, TransactionModel tx) {
    final isDark = state.isDarkMode;
    final displayTitle = tx.note.isNotEmpty ? tx.note : tx.category;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? AppTheme.darkBgElevated : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(isDark, 20)),
        title: Text(
          'Delete Expense',
          style: TextStyle(
            color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "$displayTitle" (${CurrencyFormatter.format(tx.amount, currency: state.currency)})?',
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
              state.deleteTransaction(tx.id);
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

  Widget _buildSectionHeader(String title, VoidCallback onTap, {String actionText = 'All'}) {
    final isDark = state.isDarkMode;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
            ),
          ),
        ),
      ],
    );
  }
}
