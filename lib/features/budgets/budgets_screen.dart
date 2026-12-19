import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/core/widgets/liquid_glass_container.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/budgets/widgets/budget_circular_ring.dart';
import 'package:flow/features/budgets/widgets/budget_category_tile.dart';
import 'package:flow/features/budgets/add_budget_dialog.dart';
import 'package:flow/models/budget_model.dart';
part 'budgets_screen_budgets_screen.dart';
part 'budgets_screen_part1.dart';
part 'budgets_screen_part2.dart';

class _BudgetsScreenState extends State<BudgetsScreen> {
  final DateTime _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final monthName = DateFormat('MMMM yyyy', 'en_US').format(_currentMonth);

    final totalLimit = state.budgets.fold(0.0, (sum, b) => sum + b.monthlyLimit);
    final totalSpent = state.budgets.fold(0.0, (sum, b) => sum + b.spent);

    final isDark = state.isDarkMode;
    final textPrimary = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Budget',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    LiquidGlassContainer(
                      isDark: isDark,
                      radius: 20,
                      elevated: true,
                      onTap: () => _openAddOrEditBudget(context),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      child: Row(
                        children: [
                          Icon(
                            state.budgets.isEmpty ? Icons.add : Icons.edit_outlined,
                            size: 14,
                            color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            state.budgets.isEmpty ? 'New' : 'Edit',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppTheme.darkAccentPrimary : AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 20),

              if (state.budgets.isEmpty) ...[
                // Empty state matching photo_6219746036780044497_y.jpg
                _buildEmptyState(context),
              ] else ...[
                // Active state matching photo_6219746036780044502_y.jpg
                // Month Navigator (< October 2026 >)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.chevron_left, size: 20, color: textPrimary),
                    const SizedBox(width: 8),
                    Text(
                      monthName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.chevron_right, size: 20, color: textPrimary),
                  ],
                ),
                const SizedBox(height: 28),

                // Circular Progress Ring
                BudgetCircularRing(
                  spent: totalSpent,
                  limit: totalLimit,
                  currency: state.currency,
                ),
                const SizedBox(height: 36),

                // By Category Section
                Text(
                  'By category',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 16),

                ...state.budgets.map((b) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: BudgetCategoryTile(
                        category: b.category,
                        spent: b.spent,
                        limit: b.monthlyLimit,
                        currency: state.currency,
                        icon: Icons.restaurant_rounded,
                        iconBgColor: Color(b.colorValue),
                        isDark: isDark,
                        onDelete: () => _confirmDeleteBudget(context, b),
                      ),
                    )),
                const SizedBox(height: 36),

                // Last 6 Months Section
                const Text(
                  'Last 6 months',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 12, color: AppTheme.subtle),
                    children: [
                      TextSpan(
                        text: 'Oct (in progress) • ${CurrencyFormatter.format(totalSpent, currency: state.currency)} • ',
                      ),
                      TextSpan(
                        text: '${CurrencyFormatter.format((totalLimit - totalSpent).clamp(0.0, double.infinity), currency: state.currency)} left',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF10B981)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Dotted Budget Guide Line
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'budget ${CurrencyFormatter.format(totalLimit, currency: state.currency)}',
                      style: const TextStyle(fontSize: 10, color: AppTheme.subtle),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 1,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFC8D7ED),
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

}
