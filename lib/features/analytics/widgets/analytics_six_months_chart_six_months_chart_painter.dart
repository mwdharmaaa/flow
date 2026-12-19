part of 'analytics_six_months_chart.dart';

class SixMonthsChartPainter extends CustomPainter {
  final bool hasExpense;
  final bool isDark;

  SixMonthsChartPainter({required this.hasExpense, this.isDark = false});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height - 20;

    final xSteps = [
      w * 0.05,
      w * 0.23,
      w * 0.41,
      w * 0.59,
      w * 0.77,
      w * 0.95,
    ];

    final baseY = h;

    // Draw Blue Income Line (flat along base)
    final bluePaint = Paint()
      ..color = isDark ? AppTheme.darkAccentPrimary : const Color(0xFF1D61E0)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(xSteps[4], baseY), Offset(xSteps[5], baseY), bluePaint);

    // Draw Orange Expense Line
    final orangeColor = isDark ? const Color(0xFFFF6E4A) : const Color(0xFFE85934);
    final orangePaint = Paint()
      ..color = orangeColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final octY = hasExpense ? 20.0 : baseY;

    final path = Path();
    path.moveTo(xSteps[0], baseY);
    path.lineTo(xSteps[1], baseY);
    path.lineTo(xSteps[2], baseY);
    path.lineTo(xSteps[3], baseY);
    path.lineTo(xSteps[4], baseY);
    path.lineTo(xSteps[5], octY);
    canvas.drawPath(path, orangePaint);

    // Draw Orange Dots
    final dotPaint = Paint()..color = orangeColor;
    final dotWhite = Paint()..color = isDark ? const Color(0xFF16161F) : Colors.white;

    for (int i = 0; i < 5; i++) {
      canvas.drawCircle(Offset(xSteps[i], baseY), 4.5, dotPaint);
      canvas.drawCircle(Offset(xSteps[i], baseY), 2.5, dotWhite);
    }
    // High dot on Oct
    canvas.drawCircle(Offset(xSteps[5], octY), hasExpense ? 6.5 : 4.5, dotPaint);
    if (!hasExpense) {
      canvas.drawCircle(Offset(xSteps[5], octY), 2.5, dotWhite);
    }
  }

  @override
  bool shouldRepaint(covariant SixMonthsChartPainter oldDelegate) =>
      oldDelegate.hasExpense != hasExpense || oldDelegate.isDark != isDark;
}
