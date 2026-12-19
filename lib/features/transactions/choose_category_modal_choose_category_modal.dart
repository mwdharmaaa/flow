part of 'choose_category_modal.dart';

class ChooseCategoryModal extends StatefulWidget {
  final AppState state;
  final TransactionType initialType;
  final ValueChanged<String>? onCategoryPicked;

  const ChooseCategoryModal({
    super.key,
    required this.state,
    this.initialType = TransactionType.expense,
    this.onCategoryPicked,
  });

  static Future<void> show(
    BuildContext context,
    AppState state, {
    TransactionType initialType = TransactionType.expense,
    ValueChanged<String>? onCategoryPicked,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseCategoryModal(
        state: state,
        initialType: initialType,
        onCategoryPicked: onCategoryPicked,
      ),
    );
  }

  @override
  State<ChooseCategoryModal> createState() => _ChooseCategoryModalState();
}
