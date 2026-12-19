import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/core/formatters/thousands_separator_input_formatter.dart';
import 'package:flow/core/widgets/liquid_glass_container.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/models/debt_model.dart';
part 'debts_screen_part1.dart';

class DebtsScreen extends StatelessWidget {
  final AppState state;

  const DebtsScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final isDark = state.isDarkMode;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('DEBT CONTACTS', style: TextStyle(fontSize: 11, color: AppTheme.subtle, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () => _openAddDebtDialog(context),
                  icon: const Icon(Icons.add, size: 16, color: Colors.white),
                  label: const Text('Add', style: TextStyle(color: Colors.white, fontSize: 12)),
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: state.debts.isEmpty
                  ? const Center(child: Text('No debt records yet.', style: TextStyle(fontSize: 13, color: AppTheme.subtle)))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 110),
                      physics: const BouncingScrollPhysics(),
                      cacheExtent: 300,
                      itemCount: state.debts.length,
                      itemBuilder: (_, idx) {
                        final d = state.debts[idx];
                        final isReceivable = d.type == 'receivable';
                        return LiquidGlassContainer(
                          isDark: isDark,
                          radius: 18,
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Icon(isReceivable ? Icons.call_made : Icons.call_received, color: isReceivable ? AppTheme.income : AppTheme.expense, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(d.personName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: state.isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary)),
                                    Text(isReceivable ? 'Lent' : 'Borrowed', style: TextStyle(fontSize: 10, color: isReceivable ? AppTheme.income : AppTheme.expense)),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    CurrencyFormatter.format(d.amount, currency: state.currency),
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isReceivable ? AppTheme.income : AppTheme.expense),
                                  ),
                                  if (!d.isSettled)
                                    TextButton(
                                      onPressed: () => state.settleDebt(d.id),
                                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 20)),
                                      child: const Text('Mark Settled', style: TextStyle(fontSize: 11, color: AppTheme.income, fontWeight: FontWeight.bold)),
                                    )
                                  else
                                    const Text('Settled', style: TextStyle(fontSize: 11, color: AppTheme.subtle)),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}
