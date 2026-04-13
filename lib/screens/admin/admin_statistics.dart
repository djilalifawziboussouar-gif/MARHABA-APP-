import 'package:flutter/material.dart';
import 'dart:math' as math;

class AdminStatisticsScreen extends StatelessWidget {
  const AdminStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistiques', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "État de réaction",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
            ),
            const SizedBox(height: 20),
            Center(
              child: SizedBox(
                height: 200,
                width: 200,
                child: CustomPaint(
                  painter: PieChartPainter(
                    segments: [
                      PieSegment(value: 40, color: Colors.green, label: "Approuvé"),
                      PieSegment(value: 35, color: Colors.blue, label: "En attente"),
                      PieSegment(value: 25, color: Colors.red, label: "Refusé"),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            _buildLegend(),
            const SizedBox(height: 40),
            const Text(
              "Nombre d'utilisateurs",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildBar("Jan", 0.4),
                  _buildBar("Fév", 0.6),
                  _buildBar("Mar", 0.8),
                  _buildBar("Avr", 0.5),
                  _buildBar("Mai", 0.9),
                  _buildBar("Juin", 0.7),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Column(
      children: [
        _legendItem(Colors.green, "Approuvé (40%)"),
        _legendItem(Colors.blue, "En attente (35%)"),
        _legendItem(Colors.red, "Refusé (25%)"),
      ],
    );
  }

  Widget _legendItem(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 16, height: 16, color: color),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontFamily: 'Poppins')),
        ],
      ),
    );
  }

  Widget _buildBar(String label, double heightFactor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: 150 * heightFactor,
          decoration: BoxDecoration(
            color: const Color(0xFFC4A454),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12)),
      ],
    );
  }
}

class PieSegment {
  final double value;
  final Color color;
  final String label;
  PieSegment({required this.value, required this.color, required this.label});
}

class PieChartPainter extends CustomPainter {
  final List<PieSegment> segments;
  PieChartPainter({required this.segments});

  @override
  void paint(Canvas canvas, Size size) {
    double total = segments.fold(0, (sum, item) => sum + item.value);
    double startAngle = -math.pi / 2;
    Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);

    for (var segment in segments) {
      final sweepAngle = (segment.value / total) * 2 * math.pi;
      final paint = Paint()
        ..style = PaintingStyle.fill
        ..color = segment.color;
      canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
