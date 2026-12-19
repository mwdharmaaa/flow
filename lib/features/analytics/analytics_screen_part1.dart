part of 'analytics_screen.dart';

extension AnalyticsScreenStateMethodsPart1 on _AnalyticsScreenState {
  Widget _buildTab(String label, int index, bool isDark) {
    final isSelected = _selectedTabIndex == index;
    final textPrimary = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;
    final textSecondary = isDark ? AppTheme.darkTextSecondary : AppTheme.subtle;
    final accentColor = isDark ? AppTheme.darkAccentPrimary : AppTheme.primary;

    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? textPrimary : textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 2.5,
            width: 70,
            color: isSelected ? accentColor : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
