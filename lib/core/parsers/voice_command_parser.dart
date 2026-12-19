import 'package:flow/core/parsers/indonesian_number_parser.dart';
part 'voice_command_parser_voice_command_type_group.dart';
part 'voice_command_parser_patterns.dart';
part 'voice_command_parser_budget.dart';
part 'voice_command_parser_delete.dart';

class VoiceCommandParser {
  static VoiceCommandResult parse(String input, [DateTime? referenceNow]) {
    final clean = input.trim();
    if (clean.isEmpty) return VoiceCommandResult.notACommand;

    final lower = clean.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

    // 1. Check Restore / Undo History
    if (_restorePattern.hasMatch(lower)) {
      return const VoiceCommandResult(
        type: VoiceCommandType.restoreHistory,
        description: 'Pulihkan riwayat transaksi yang dihapus',
        isCommand: true,
      );
    }

    final budgetResult = _parseBudgetCommand(lower);
    if (budgetResult != null) return budgetResult;

    // 3. Check Delete All History
    if (_deleteAllPattern.hasMatch(lower)) {
      return const VoiceCommandResult(
        type: VoiceCommandType.deleteAllHistory,
        description: 'Hapus seluruh riwayat transaksi',
        isCommand: true,
      );
    }
    return _parseDeleteHistoryCommand(lower, referenceNow);
  }

  static String formatDate(DateTime dt) {
    const months = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${dt.day} ${months[dt.month]} ${dt.year}';
  }
}
