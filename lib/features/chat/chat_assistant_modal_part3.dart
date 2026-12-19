part of 'chat_assistant_modal.dart';

extension ChatAssistantModalStateMethodsPart3 on _ChatAssistantModalState {
  Widget _buildInputBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkBgElevated : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppTheme.darkBorderSubtle : AppTheme.border,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkBgBase : const Color(0xFFF6F8FB),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? AppTheme.darkBorderSubtle : AppTheme.border,
                  ),
                ),
                child: TextField(
                  controller: _controller,
                  autofocus: true,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _handleSend,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Ketik contoh: kopi 18k...',
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.mic_none_rounded, color: AppTheme.primary, size: 22),
              tooltip: 'Voice Input',
              onPressed: () {
                Navigator.of(context).pop();
                VoiceAssistantModal.show(context, widget.state);
              },
            ),
            IconButton(
              icon: const Icon(Icons.receipt_long_outlined, color: AppTheme.primary, size: 20),
              tooltip: 'Pindai Struk',
              onPressed: () {
                Navigator.of(context).pop();
                ReceiptScannerModal.show(context, widget.state);
              },
            ),
            GestureDetector(
              onTap: () => _handleSend(_controller.text),
              child: Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: AppTheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_upward_rounded, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
