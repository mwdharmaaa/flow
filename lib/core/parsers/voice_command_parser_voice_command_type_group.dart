part of 'voice_command_parser.dart';

enum VoiceCommandType {
  deleteAllHistory,
  deleteHistoryByDate,
  restoreHistory,
  addOrUpdateBudget,
  unknown,
}

class VoiceCommandResult {
  final VoiceCommandType type;
  final String description;
  final DateTime? targetDate;
  final String? targetCategory;
  final String? targetWallet;
  final double? targetAmount;
  final bool isCommand;

  const VoiceCommandResult({
    required this.type,
    required this.description,
    this.targetDate,
    this.targetCategory,
    this.targetWallet,
    this.targetAmount,
    required this.isCommand,
  });

  static const VoiceCommandResult notACommand = VoiceCommandResult(
    type: VoiceCommandType.unknown,
    description: '',
    isCommand: false,
  );
}
