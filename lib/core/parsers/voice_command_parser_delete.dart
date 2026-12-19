part of 'voice_command_parser.dart';

VoiceCommandResult _parseDeleteHistoryCommand(String lower, DateTime? referenceNow) {
  // 2. Check Delete History By Date
  final isDeleteAction = _deletePrefixPattern.hasMatch(lower) ||
      lower.startsWith('hapus') ||
      lower.startsWith('bersihkan');

  if (!isDeleteAction) return VoiceCommandResult.notACommand;

  final now = referenceNow ?? DateTime.now();

  // Check "hari ini"
  if (lower.contains('hari ini')) {
    final targetDate = DateTime(now.year, now.month, now.day);
    return VoiceCommandResult(
      type: VoiceCommandType.deleteHistoryByDate,
      targetDate: targetDate,
      description: 'Hapus riwayat hari ini (${VoiceCommandParser.formatDate(targetDate)})',
      isCommand: true,
    );
  }

  // Check "kemarin"
  if (lower.contains('kemarin')) {
    final yesterday = now.subtract(const Duration(days: 1));
    final targetDate = DateTime(yesterday.year, yesterday.month, yesterday.day);
    return VoiceCommandResult(
      type: VoiceCommandType.deleteHistoryByDate,
      targetDate: targetDate,
      description: 'Hapus riwayat kemarin (${VoiceCommandParser.formatDate(targetDate)})',
      isCommand: true,
    );
  }

  // Normalize spoken numbers before date regex (e.g. "tanggal sepuluh" -> "tanggal 10")
  final numNormalized = IndonesianNumberParser.normalize(lower);

  // Check formatted date (e.g. 10/10/2026 or 10-10-2026)
  final formatMatch = _formattedDatePattern.firstMatch(numNormalized);
  if (formatMatch != null) {
    final day = int.tryParse(formatMatch.group(1)!) ?? now.day;
    final month = int.tryParse(formatMatch.group(2)!) ?? now.month;
    final rawYear = formatMatch.group(3);
    int year = now.year;
    if (rawYear != null) {
      year = int.tryParse(rawYear) ?? now.year;
      if (year < 100) year += 2000;
    }
    final targetDate = DateTime(year, month, day);
    return VoiceCommandResult(
      type: VoiceCommandType.deleteHistoryByDate,
      targetDate: targetDate,
      description: 'Hapus riwayat tanggal ${VoiceCommandParser.formatDate(targetDate)}',
      isCommand: true,
    );
  }

  // Check explicit date (e.g. "tanggal 10 oktober 2026" or "tgl 5")
  final explicitMatch = _explicitDatePattern.firstMatch(numNormalized);
  if (explicitMatch != null) {
    final day = int.tryParse(explicitMatch.group(1)!) ?? now.day;
    final rawMonth = (explicitMatch.group(2) ?? '').toLowerCase();
    final month = _monthMap[rawMonth] ?? now.month;
    final year = int.tryParse(explicitMatch.group(3) ?? '') ?? now.year;
    final targetDate = DateTime(year, month, day);
    return VoiceCommandResult(
      type: VoiceCommandType.deleteHistoryByDate,
      targetDate: targetDate,
      description: 'Hapus riwayat tanggal ${VoiceCommandParser.formatDate(targetDate)}',
      isCommand: true,
    );
  }

  return VoiceCommandResult.notACommand;
}
