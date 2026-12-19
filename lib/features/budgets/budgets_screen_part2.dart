part of 'budgets_screen.dart';

extension BudgetsScreenStateMethodsPart2 on _BudgetsScreenState {
  Widget _buildSkeletonRow(double leftWidth, double rightWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: leftWidth,
          height: 10,
          decoration: BoxDecoration(
            color: const Color(0xFFE8EEF8),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        Container(
          width: rightWidth,
          height: 10,
          decoration: BoxDecoration(
            color: const Color(0xFFE8EEF8),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ],
    );
  }

  Widget _buildFullSkeletonBar() {
    return Container(
      width: double.infinity,
      height: 10,
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF8),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
