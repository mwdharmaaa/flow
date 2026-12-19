part of 'transaction_detail_rows.dart';

extension TransactionDetailRowsMethodsPart1 on TransactionDetailRows {
  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final isToday = dt.year == now.year && dt.month == now.month && dt.day == now.day;
    if (isToday) {
      return 'Today, ${DateFormat('d MMM').format(dt)}';
    }
    return DateFormat('d MMM yyyy').format(dt);
  }
}
