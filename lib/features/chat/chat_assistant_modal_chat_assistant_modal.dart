part of 'chat_assistant_modal.dart';

class ChatAssistantModal extends StatefulWidget {
  final AppState state;
  final String? initialText;

  const ChatAssistantModal({
    super.key,
    required this.state,
    this.initialText,
  });

  static Future<void> show(BuildContext context, AppState state, {String? initialText}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChatAssistantModal(state: state, initialText: initialText),
    );
  }

  @override
  State<ChatAssistantModal> createState() => _ChatAssistantModalState();
}
