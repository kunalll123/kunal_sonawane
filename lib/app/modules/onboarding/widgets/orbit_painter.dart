import 'dart:math';
import 'package:flutter/material.dart';

class OrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    void arc({
      required double radius,
      required double stroke,
      required Color color,
      required double startDeg,
      required double sweepDeg,
    }) {
      final rect = Rect.fromCircle(center: center, radius: radius);

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = color
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, _rad(startDeg), _rad(sweepDeg), false, paint);
    }

    // OUTER RINGS — EXACT VALUES KEPT

    arc(
      radius: 250,
      stroke: 3.9,
      color: const Color(0xFFB754FE),
      startDeg: -200,
      sweepDeg: 220,
    );

    arc(
      radius: 210,
      stroke: 3.9,
      color: const Color(0xFF6A5EF8),
      startDeg: -80,
      sweepDeg: 200,
    );

    arc(
      radius: 175,
      stroke: 2.6,
      color: const Color(0xFF24BEFF),
      startDeg: -150,
      sweepDeg: 140,
    );

    arc(
      radius: 155,
      stroke: 2.6,
      color: const Color(0xFF05FE8A),
      startDeg: -170,
      sweepDeg: 120,
    );

    arc(
      radius: 120,
      stroke: 3.9,
      color: const Color(0xFFFFF31F),
      startDeg: -40,
      sweepDeg: 180,
    );

    arc(
      radius: 95,
      stroke: 3.9,
      color: const Color(0xFFFE5F2E),
      startDeg: 40,
      sweepDeg: 220,
    );

    arc(
      radius: 78,
      stroke: 3.9,
      color: const Color(0xFFFF222B),
      startDeg: 250,
      sweepDeg: 180,
    );
  }

  double _rad(double d) => d * pi / 180;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
