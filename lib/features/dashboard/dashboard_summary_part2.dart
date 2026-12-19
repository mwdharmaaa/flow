part of 'dashboard_summary.dart';

extension DashboardSummaryMethodsPart2 on DashboardSummary {
  Widget _buildEmptyTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String buttonLabel,
    required VoidCallback onTap,
  }) {
    final isDark = state.isDarkMode;
    return LiquidGlassContainer(
      isDark: isDark,
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkBgSurface : AppTheme.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onTap,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              buttonLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWalletCard(AccountModel account) {
    final isDark = state.isDarkMode;
    Color bg = isDark ? AppTheme.darkBgElevated : const Color(0xFFF0FDF4); // mint
    Color iconColor = const Color(0xFF10B981);
    if (account.name.toLowerCase().contains('gopay')) {
      bg = isDark ? AppTheme.darkBgElevated : const Color(0xFFFFF1F2);
      iconColor = const Color(0xFF00AED6);
    } else if (account.name.toLowerCase().contains('jago')) {
      bg = isDark ? AppTheme.darkBgElevated : const Color(0xFFFFFBEB);
      iconColor = const Color(0xFFFF8B00);
    }

    return LiquidGlassContainer(
      isDark: isDark,
      width: 108,
      radius: 18,
      elevated: true,
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: iconColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.account_balance_wallet, size: 12, color: Colors.white),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                account.name,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                CurrencyFormatter.format(account.balance, currency: state.currency),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
