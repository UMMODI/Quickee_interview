import 'package:flutter/material.dart';
import 'package:quickee_app/presentation/widgets/chart_painter.dart';

class ChartWidget extends StatelessWidget {
  final List<double> data;

  const ChartWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: CustomPaint(
        painter: ChartPainter(data),
      ),
    );
  }
}