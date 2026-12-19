part of 'transaction_card.dart';

extension TransactionCardMethodsPart1 on TransactionCard {
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Makanan':
        return Icons.restaurant;
      case 'Belanja':
        return Icons.shopping_bag;
      case 'Transportasi':
        return Icons.directions_car;
      case 'Tagihan':
        return Icons.receipt;
      case 'Hiburan':
        return Icons.movie;
      case 'Kesehatan':
        return Icons.local_hospital;
      case 'Pendidikan':
        return Icons.school;
      case 'Gaji':
        return Icons.payments;
      case 'Investasi':
        return Icons.trending_up;
      case 'Transfer':
      case 'Transfer Saldo':
        return Icons.swap_horiz;
      default:
        return Icons.more_horiz;
    }
  }

  Color _getCategoryColor(String category, TransactionType type) {
    if (type == TransactionType.transfer) return AppTheme.transfer;
    if (type == TransactionType.income) return AppTheme.income;

    switch (category) {
      case 'Makanan':
        return const Color(0xFFF43F5E);
      case 'Belanja':
        return const Color(0xFFEC4899);
      case 'Transportasi':
        return const Color(0xFF3B82F6);
      case 'Tagihan':
        return const Color(0xFFEAB308);
      case 'Hiburan':
        return const Color(0xFF8B5CF6);
      case 'Kesehatan':
        return const Color(0xFF10B981);
      default:
        return AppTheme.subtle;
    }
  }
}
