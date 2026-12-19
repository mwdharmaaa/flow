part of 'dashboard_hero.dart';

extension DashboardHeroStateMethodsPart1 on _DashboardHeroState {
  Widget _buildCurrencyPill(String currency, bool isDark) {
    return GestureDetector(
      onTap: () => CurrencyPickerModal.show(context, widget.state),
      child: LiquidGlassContainer(
        isDark: isDark,
        radius: 20,
        elevated: true,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currency,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
              ),
            ),
            const SizedBox(width: 3),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 14,
              color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPill(String text, bool isDark) {
    return LiquidGlassContainer(
      isDark: isDark,
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
        ),
      ),
    );
  }

  Widget _buildBadgePill(String text, bool isDark) {
    return LiquidGlassContainer(
      isDark: isDark,
      radius: 20,
      elevated: true,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
        ),
      ),
    );
  }

  Widget _buildActionPill({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return LiquidGlassContainer(
      isDark: isDark,
      height: 48,
      radius: 26,
      elevated: true,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
