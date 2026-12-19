import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/parsers/nlp_transaction_parser.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/chat/chat_assistant_modal.dart';
import 'package:flow/features/voice/voice_assistant_modal.dart';
part 'chat_prompt_bar_chat_prompt_bar.dart';
part 'chat_prompt_bar_part1.dart';

class _ChatPromptBarState extends State<ChatPromptBar> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final has = _controller.text.trim().isNotEmpty;
      if (has != _hasText) {
        setState(() => _hasText = has);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.state.isDarkMode;
    final primaryAccent = isDark ? AppTheme.darkAccentPrimary : AppTheme.primary;
    final textSubtle = isDark ? AppTheme.darkTextSecondary : AppTheme.subtle;

    final barRadius = AppTheme.borderRadius(isDark, 18);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: AppTheme.liquidGlassDecoration(
        isDark: isDark,
        radius: 18,
        elevated: true,
      ),
      child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.chat_bubble_outline_rounded, size: 18, color: primaryAccent),
                onPressed: () => _openChatModal(_controller.text),
                tooltip: 'Open Chat Assistant',
                splashRadius: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _handleSubmit,
                  style: TextStyle(fontSize: 13, color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Try typing "coffee 18k" in chat',
                    hintStyle: TextStyle(fontSize: 12, color: textSubtle),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              if (_hasText)
                IconButton(
                  icon: Icon(Icons.arrow_upward_rounded, size: 18, color: primaryAccent),
                  onPressed: () => _handleSubmit(_controller.text),
                  splashRadius: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                )
              else
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.mic_none_rounded, size: 18, color: primaryAccent),
                      onPressed: () => VoiceAssistantModal.show(context, widget.state),
                      tooltip: 'Voice Input',
                      splashRadius: 18,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                    ),
                    IconButton(
                      icon: Icon(Icons.chevron_right, size: 20, color: textSubtle),
                      onPressed: () => _openChatModal(),
                      splashRadius: 18,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 26, minHeight: 30),
                    ),
                  ],
                ),
            ],
          ),
        );
  }
}
