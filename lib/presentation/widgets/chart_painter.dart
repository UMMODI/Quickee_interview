import 'package:flutter/material.dart';

class ChartPainter extends CustomPainter {
  final List<double> prices;

  ChartPainter(this.prices);

/*  @override
  void paint(Canvas canvas, Size size) {
    if (prices.isEmpty) return;

    final paint = Paint()
      ..color = Colors.greenAccent
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();

    // Find min & max
    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);

    final range = (maxPrice - minPrice == 0) ? 1 : (maxPrice - minPrice);

    final dx = size.width / (prices.length - 1);

    for (int i = 0; i < prices.length; i++) {
      final x = i * dx;

      final normalized = (prices[i] - minPrice) / range;
      final y = size.height - (normalized * size.height);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }*/

  @override
  void paint(Canvas canvas, Size size) {
    if (prices.isEmpty) return;

    // 🧠 Find min & max
    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);
    final range = (maxPrice - minPrice == 0) ? 1 : (maxPrice - minPrice);

    final dx = size.width / (prices.length - 1);

    final path = Path();

    for (int i = 0; i < prices.length; i++) {
      final x = i * dx;
      final normalized = (prices[i] - minPrice) / range;
      final y = size.height - (normalized * size.height);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // 🎨 Gradient Line
    final linePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.greenAccent, Colors.blueAccent],
      ).createShader(rect)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    // 🎨 Fill Area Below Line
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.greenAccent.withOpacity(0.3),
          Colors.transparent,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(rect);

    // Draw fill first
    canvas.drawPath(fillPath, fillPaint);

    // Draw line on top
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant ChartPainter oldDelegate) {
    return oldDelegate.prices != prices;
  }
}