import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
part 'analytics_six_months_chart_six_months_chart_painter.dart';

class AnalyticsSixMonthsChart extends StatelessWidget {
  final double incomeOct;
  final double expenseOct;
  final String currency;
  final bool isDark;

  const AnalyticsSixMonthsChart({
    super.key,
    required this.incomeOct,
    required this.expenseOct,
    required this.currency,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    const months = ['May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'];
    final textPrimary = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;
    final textSecondary = isDark ? AppTheme.darkTextSecondary : AppTheme.subtle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Last 6 months',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 8),

        // Legend Row
        Row(
          children: [
            Container(
              width: 14,
              height: 3,
              color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
            ),
            const SizedBox(width: 6),
            Text('Income', style: TextStyle(fontSize: 12, color: textSecondary)),
            const SizedBox(width: 16),
            Container(width: 14, height: 3, color: const Color(0xFFE85934)),
            const SizedBox(width: 6),
            Text('Expenses', style: TextStyle(fontSize: 12, color: textSecondary)),
          ],
        ),
        const SizedBox(height: 6),

        // Subtitle
        Text(
          'Oct (in progress) • in ${CurrencyFormatter.format(incomeOct, currency: currency)} • out ${CurrencyFormatter.format(expenseOct, currency: currency)}',
          style: TextStyle(fontSize: 12, color: textSecondary),
        ),
        const SizedBox(height: 20),

        // 6-Month Line Chart
        SizedBox(
          height: 140,
          child: CustomPaint(
            size: const Size(double.infinity, 140),
            painter: SixMonthsChartPainter(
              hasExpense: expenseOct > 0,
              isDark: isDark,
            ),
          ),
        ),

        // Month Labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: months.map((m) {
            final isCurrent = m == 'Oct';
            return Text(
              m,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                color: isCurrent ? textPrimary : textSecondary,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
