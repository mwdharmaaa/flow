part of 'dashboard_hero.dart';

class DashboardHero extends StatefulWidget {
  final double monthExpense;
  final String currency;
  final DateTime currentMonth;
  final VoidCallback onAddTransaction;
  final AppState state;

  const DashboardHero({
    super.key,
    required this.monthExpense,
    required this.currency,
    required this.currentMonth,
    required this.onAddTransaction,
    required this.state,
  });

  @override
  State<DashboardHero> createState() => _DashboardHeroState();
}
