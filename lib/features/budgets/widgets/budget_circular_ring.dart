import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
part 'budget_circular_ring_ring_painter.dart';

class BudgetCircularRing extends StatelessWidget {
  final double spent;
  final double limit;
  final String currency;

  const BudgetCircularRing({
    super.key,
    required this.spent,
    required this.limit,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final validLimit = limit;
    final validSpent = spent;
    final percentage = validLimit > 0 ? (validSpent / validLimit * 100).clamp(0, 100).toInt() : 0;
    final remaining = (validLimit - validSpent).clamp(0.0, double.infinity);
    final daysLeft = math.max(1, 31 - DateTime.now().day);
    final perDay = remaining / daysLeft;

    return Column(
      children: [
        // Circular Ring
        RepaintBoundary(
          child: SizedBox(
            width: 170,
            height: 170,
            child: CustomPaint(
              painter: RingPainter(
                progress: validSpent / validLimit,
                ringColor: const Color(0xFFE8EEF8),
                progressColor: AppTheme.primary,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$percentage%',
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const Text(
                      'used',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.subtle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Spent / Limit Text
        Text(
          CurrencyFormatter.format(validSpent, currency: currency),
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '/ ${CurrencyFormatter.format(validLimit, currency: currency)}',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.subtle,
          ),
        ),
        const SizedBox(height: 12),

        // On Track Text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: AppTheme.subtle, height: 1.4),
              children: [
                const TextSpan(
                  text: 'On track. ',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF10B981)),
                ),
                TextSpan(
                  text: '${CurrencyFormatter.format(remaining, currency: currency)} left is enough for ${CurrencyFormatter.format(perDay, currency: currency)}/day until the end of the month.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
