part of 'receipt_scanner_modal.dart';

class ReceiptScannerModal extends StatefulWidget {
  final AppState state;

  const ReceiptScannerModal({super.key, required this.state});

  static Future<void> show(BuildContext context, AppState state) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ReceiptScannerModal(state: state),
    );
  }

  @override
  State<ReceiptScannerModal> createState() => _ReceiptScannerModalState();
}
