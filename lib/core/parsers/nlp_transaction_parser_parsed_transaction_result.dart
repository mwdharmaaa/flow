part of 'nlp_transaction_parser.dart';

class ParsedTransactionResult {
  final double amount;
  final String category;
  final TransactionType type;
  final String title;
  final bool isValid;
  final String? walletName;

  const ParsedTransactionResult({
    required this.amount,
    required this.category,
    required this.type,
    required this.title,
    required this.isValid,
    this.walletName,
  });

  static const ParsedTransactionResult invalid = ParsedTransactionResult(
    amount: 0.0,
    category: 'Other',
    type: TransactionType.expense,
    title: '',
    isValid: false,
    walletName: null,
  );
}
