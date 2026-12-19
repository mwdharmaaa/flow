import 'package:flow/models/transaction_model.dart';
import 'package:flow/core/parsers/indonesian_number_parser.dart';
part 'nlp_transaction_parser_parsed_transaction_result.dart';
part 'nlp_transaction_parser_data.dart';
part 'nlp_transaction_parser_patterns.dart';
part 'nlp_transaction_parser_segment.dart';

class NlpTransactionParser {
  static List<String> _subdivideSegment(String text, List<RegExpMatch> matches) {
    if (matches.length <= 1) return [text];
    final isPrefix = matches.first.start <= 2;
    final List<String> subs = [];
    int prev = 0;

    for (int i = isPrefix ? 1 : 0; i < (isPrefix ? matches.length : matches.length - 1); i++) {
      final idx = isPrefix ? matches[i].start : matches[i].end;
      subs.add(text.substring(prev, idx).trim());
      prev = idx;
    }
    subs.add(text.substring(prev).trim());
    return subs.where((s) => s.isNotEmpty).toList();
  }

  static ParsedTransactionResult _parseSegment(String segment) {
    final clean = segment.trim();
    if (clean.isEmpty) return ParsedTransactionResult.invalid;

    final lower = clean.toLowerCase();
    final amountMatch = _amountPattern.firstMatch(lower);
    if (amountMatch == null) return ParsedTransactionResult.invalid;

    String cleanNum = amountMatch.group(1)!;
    if (RegExp(r'^\d{1,3}(?:\.\d{3})+$').hasMatch(cleanNum)) {
      cleanNum = cleanNum.replaceAll('.', '');
    } else {
      cleanNum = cleanNum.replaceAll(',', '.');
    }

    final rawNum = double.tryParse(cleanNum);
    if (rawNum == null || rawNum <= 0) return ParsedTransactionResult.invalid;

    final suffix = (amountMatch.group(2) ?? '').toLowerCase();
    double multiplier = 1.0;
    if (suffix == 'k' || suffix == 'rb' || suffix == 'ribu') {
      multiplier = 1000.0;
    } else if (suffix == 'jt' || suffix == 'juta' || suffix == 'm' || suffix == 'mio' || suffix == 'million') {
      multiplier = 1000000.0;
    } else if (rawNum < 1000 && !lower.contains('rp')) {
      multiplier = 1000.0;
    }

    final finalAmount = rawNum * multiplier;

    // Extract target wallet if present (e.g. "di gopay", "pake bca", "masuk ke cash")
    String? detectedWallet;
    final walletMatch = _walletPrepositionPattern.firstMatch(lower);
    if (walletMatch != null) {
      final rawW = (walletMatch.group(1) ?? walletMatch.group(2) ?? '').toLowerCase();
      if (_knownWallets.containsKey(rawW)) {
        detectedWallet = _knownWallets[rawW];
      } else if (rawW.isNotEmpty && rawW != 'jalan') {
        detectedWallet = rawW[0].toUpperCase() + rawW.substring(1).toLowerCase();
      }
    }

    String itemTitle = lower.replaceAll(amountMatch.group(0)!, '');
    if (walletMatch != null && detectedWallet != null) {
      itemTitle = itemTitle.replaceAll(walletMatch.group(0)!, '');
    }

    itemTitle = itemTitle.replaceAll(RegExp(r'\s+'), ' ').trim();
    itemTitle = itemTitle.replaceFirst(_leadingPronounPattern, '').trim();
    itemTitle = itemTitle.replaceFirst(_leadingConjunctionPattern, '').trim();

    final verbMatch = _leadingActionVerbPattern.firstMatch(itemTitle);
    String? strippedVerb = verbMatch?.group(0)?.trim();
    itemTitle = itemTitle.replaceFirst(_leadingActionVerbPattern, '').trim();

    String detectedCategory = 'Other';
    TransactionType detectedType = TransactionType.expense;

    for (var entry in _categoryKeywords.entries) {
      for (var kw in entry.value) {
        if (lower.contains(kw)) {
          detectedCategory = entry.key;
          break;
        }
      }
      if (detectedCategory != 'Other') break;
    }

    if (_incomeCategories.contains(detectedCategory) || _incomePattern.hasMatch(lower)) {
      detectedType = TransactionType.income;
      if (detectedCategory == 'Other') {
        detectedCategory = 'Income';
      }
    }

    if (itemTitle.isEmpty) {
      if (strippedVerb != null && strippedVerb.isNotEmpty) {
        final v = strippedVerb.toLowerCase();
        if (v.contains('jajan')) {
          itemTitle = 'Jajan';
        } else if (v.contains('beli') || v.contains('pesan') || v.contains('order')) {
          itemTitle = detectedCategory != 'Other' ? detectedCategory : 'Belanja';
        } else if (v.contains('bayar')) {
          itemTitle = 'Pembayaran';
        } else {
          itemTitle = detectedCategory != 'Other'
              ? detectedCategory
              : (detectedType == TransactionType.income ? 'Pemasukan' : 'Pengeluaran');
        }
      } else if (detectedCategory != 'Other') {
        itemTitle = detectedCategory;
      } else {
        itemTitle = detectedType == TransactionType.income ? 'Pemasukan' : 'Pengeluaran';
      }
    }

    final formattedTitle = _formatTitle(itemTitle);

    return ParsedTransactionResult(
      amount: finalAmount,
      category: detectedCategory,
      type: detectedType,
      title: formattedTitle,
      isValid: true,
      walletName: detectedWallet,
    );
  }

  static String _formatTitle(String raw) {
    final clean = raw.trim();
    if (clean.isEmpty) return 'Pengeluaran';
    return clean
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
        .join(' ');
  }
}
