part of 'receipt_viewfinder.dart';

extension ReceiptViewfinderStateMethodsPart1 on _ReceiptViewfinderState {
  Widget _buildCorner({required bool isTop, required bool isLeft}) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        border: Border(
          top: isTop ? const BorderSide(color: AppTheme.primary, width: 2.5) : BorderSide.none,
          bottom: !isTop ? const BorderSide(color: AppTheme.primary, width: 2.5) : BorderSide.none,
          left: isLeft ? const BorderSide(color: AppTheme.primary, width: 2.5) : BorderSide.none,
          right: !isLeft ? const BorderSide(color: AppTheme.primary, width: 2.5) : BorderSide.none,
        ),
      ),
    );
  }
}
