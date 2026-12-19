import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/parsers/nlp_transaction_parser.dart';
import 'package:flow/core/parsers/voice_command_parser.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/core/services/voice_service.dart';
import 'package:flow/core/services/speech/speech_recognition_service.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/models/account_model.dart';
import 'package:flow/models/budget_model.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/voice/voice_waveform_visualizer.dart';
import 'package:flow/features/voice/voice_preset_chips.dart';
part 'voice_assistant_modal_voice_assistant_modal.dart';
part 'voice_assistant_modal_part1.dart';
part 'voice_assistant_modal_part2.dart';
part 'voice_assistant_modal_part3.dart';
part 'voice_assistant_modal_part4.dart';

class _VoiceAssistantModalState extends State<VoiceAssistantModal> {
  final TextEditingController _transcriptController = TextEditingController();
  bool _isListening = false;
  List<ParsedTransactionResult> _parsedResults = [];
  VoiceCommandResult _detectedCommand = VoiceCommandResult.notACommand;
  bool _speakResponse = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _toggleListening();
      }
    });
  }

  @override
  void dispose() {
    SpeechRecognitionService.instance.stopListening();
    _transcriptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.state.isDarkMode;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final sheetRadius = AppTheme.verticalTop(isDark, 24);

    return ClipRRect(
      borderRadius: sheetRadius,
      child: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 20 + bottomInset),
        decoration: AppTheme.liquidGlassDecoration(
          isDark: isDark,
          borderRadius: sheetRadius,
          elevated: true,
        ),
        child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkBorderSubtle : AppTheme.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pencatat Suara (Voice Input & Output)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            VoiceWaveformVisualizer(isListening: _isListening),
            const SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: () => _toggleListening(),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: _isListening ? AppTheme.expense : AppTheme.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_isListening ? AppTheme.expense : AppTheme.primary)
                            .withValues(alpha: 0.35),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isListening ? Icons.stop_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _transcriptController,
              textAlign: TextAlign.center,
              onChanged: _processTranscript,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Ketuk mikrofon atau sebutkan transaksi',
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
                ),
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 12),
            VoicePresetChips(
              isDark: isDark,
              onSelect: (val) => _toggleListening(val),
            ),
            if (_detectedCommand.isCommand) ...[
              const SizedBox(height: 16),
              _buildCommandCard(isDark),
            ] else if (_parsedResults.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildResultCard(isDark),
            ],
          ],
        ),
      ),
    ),
  );
  }

}
