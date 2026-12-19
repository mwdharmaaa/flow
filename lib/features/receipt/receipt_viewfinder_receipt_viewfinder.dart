part of 'receipt_viewfinder.dart';

class ReceiptViewfinder extends StatefulWidget {
  final bool isScanning;
  final Uint8List? imageBytes;
  final VoidCallback? onRetake;

  const ReceiptViewfinder({
    super.key,
    this.isScanning = false,
    this.imageBytes,
    this.onRetake,
  });

  @override
  State<ReceiptViewfinder> createState() => _ReceiptViewfinderState();
}
