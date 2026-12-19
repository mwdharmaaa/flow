import 'package:flutter/material.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/parsers/nlp_transaction_parser.dart';
import 'package:flow/core/formatters/currency_formatter.dart';
import 'package:flow/models/transaction_model.dart';
import 'package:flow/state/app_state.dart';
import 'package:flow/features/chat/chat_message.dart';
import 'package:flow/features/chat/chat_message_bubble.dart';
import 'package:flow/core/services/voice_service.dart';
import 'package:flow/features/voice/voice_assistant_modal.dart';
import 'package:flow/features/receipt/receipt_scanner_modal.dart';
part 'chat_assistant_modal_chat_assistant_modal.dart';
part 'chat_assistant_modal_part1.dart';
part 'chat_assistant_modal_part2.dart';
part 'chat_assistant_modal_part3.dart';

class _ChatAssistantModalState extends State<ChatAssistantModal> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isVoiceOutputEnabled = true;

  final List<String> _suggestions = const [
    'coffee 18k',
    'lunch 25k',
    'bensin 20k',
    'gaji 5jt',
    'listrik 150k',
    'shopee 80k',
  ];

  @override
  void initState() {
    super.initState();
    _messages.add(
      ChatMessage(
        text: 'Hi! Ketik transaksi dengan format natural, contoh "coffee 18k", "bensin 20k", atau "gaji 5jt".',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );

    if (widget.initialText != null && widget.initialText!.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _handleSend(widget.initialText!.trim());
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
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
        height: MediaQuery.of(context).size.height * 0.75,
        margin: EdgeInsets.only(bottom: bottomInset),
        decoration: AppTheme.liquidGlassDecoration(
          isDark: isDark,
          borderRadius: sheetRadius,
          elevated: true,
        ),
        child: Column(
          children: [
            _buildHeader(isDark),
            _buildSuggestions(isDark),
            Expanded(child: _buildMessagesList()),
            _buildInputBar(isDark),
          ],
        ),
      ),
    );
  }

}
