import 'package:flow/models/transaction_model.dart';
import 'package:flow/core/parsers/indonesian_number_parser.dart';
part 'nlp_transaction_parser_parsed_transaction_result.dart';
part 'nlp_transaction_parser_data.dart';
part 'nlp_transaction_parser_patterns.dart';
part 'nlp_transaction_parser_segment.dart';

class NlpTransactionParser {
  static String phoneticNormalize(String input) {
    if (input.isEmpty) return input;
    String res = input;

    // 1. Separate attached matcha and digits: "matcha28k" -> "matcha 28k"
    res = res.replaceAllMapped(_attachedMatchaNumberPattern, (m) => '${m[0]} ');

    // 2. Normalize "match 28k" -> "matcha 28k"
    res = res.replaceAllMapped(_matchFollowedByAmount, (_) => 'matcha ');

    // 3. Normalize all matcha phonetic variants to "matcha"
    res = res.replaceAll(_matchaPhoneticPattern, 'matcha');

    // 4. Normalize common beverage variants like "es teh" -> "esteh"
    res = res.replaceAll(_esTehPhoneticPattern, 'esteh');

    return res;
  }

  static ParsedTransactionResult parse(String input) {
    final all = parseAll(input);
    return all.isNotEmpty ? all.first : ParsedTransactionResult.invalid;
  }

  static List<ParsedTransactionResult> parseAll(String input) {
    final cleanInput = input.trim();
    if (cleanInput.isEmpty) return const [];

    final phoneticallyNormalized = phoneticNormalize(cleanInput);
    final normalized = IndonesianNumberParser.normalize(phoneticallyNormalized);
    if (normalized.isEmpty) return const [];

    final rawSegments = normalized.split(_conjunctionSplitter);
    final List<String> segments = [];

    for (final seg in rawSegments) {
      final trimmed = seg.trim();
      if (trimmed.isEmpty) continue;
      final matches = _amountPattern.allMatches(trimmed).toList();
      if (matches.length > 1) {
        segments.addAll(_subdivideSegment(trimmed, matches));
      } else {
        segments.add(trimmed);
      }
    }

    final List<ParsedTransactionResult> results = [];
    for (final seg in segments) {
      final res = _parseSegment(seg);
      if (res.isValid) results.add(res);
    }
    return results;
  }
}
