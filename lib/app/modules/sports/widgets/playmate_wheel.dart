import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:get/get.dart';
import '../controller/sports_controller.dart';

class PlaymateHighFidelityWheel extends StatefulWidget {
  const PlaymateHighFidelityWheel({super.key});

  @override
  State<PlaymateHighFidelityWheel> createState() =>
      _PlaymateHighFidelityWheelState();
}

class _PlaymateHighFidelityWheelState extends State<PlaymateHighFidelityWheel> {
  final controller = Get.find<SportsController>();

  double _turns = 0; // accumulative turns

  void _spinTo(int index) {
    controller.setWheelIndex(index);

    setState(() {
      _turns += 1 - (index * 0.25); // ✅ one full spin + land on segment
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          /// Show More (unchanged)
          Positioned(
            bottom: 235,
            child: const Text(
              "Show More",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                decoration: TextDecoration.underline,
              ),
            ),
          ),

          /// Wheel
          Positioned(
            bottom: -190,
            child: AnimatedRotation(
              turns: _turns,
              duration: const Duration(milliseconds: 900), // smoother spin
              curve: Curves.easeOutCubic,
              child: SizedBox(
                width: 420,
                height: 420,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    _segment(
                      0,
                      "SPORTS",
                      const Color(0xFF3ABEF9),
                      Icons.sports_soccer,
                      0,
                    ),

                    _segment(
                      1,
                      "HOBBIES",
                      const Color(0xFFC6FF7A),
                      Icons.palette,
                      math.pi / 2,
                    ),

                    _segment(
                      2,
                      "INTERESTS",
                      const Color(0xFFFFA1F5),
                      Icons.favorite,
                      math.pi,
                    ),

                    _segment(
                      3,
                      "ACTIVITIES",
                      const Color(0xFFFFB38E),
                      Icons.local_activity,
                      -math.pi / 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _segment(
    int index,
    String label,
    Color color,
    IconData icon,
    double angle,
  ) {
    return Transform.rotate(
      angle: angle,
      child: Align(
        alignment: Alignment.topCenter,
        child: GestureDetector(
          onTap: () => _spinTo(index), // ✅ spin instead of direct rotate
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(160, 150),
                painter: ExactSegmentPainter(color),
              ),
              Positioned(
                top: 35,
                child: Column(
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: Color(0xFF1A1A1A),
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Icon(icon, size: 28, color: Colors.black87),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExactSegmentPainter extends CustomPainter {
  final Color color;
  ExactSegmentPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final glow = Paint()
      ..color = color.withOpacity(.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * .22, h * .92)
      ..quadraticBezierTo(w * .5, h * .72, w * .78, h * .92)
      ..lineTo(w * .96, h * .25)
      ..quadraticBezierTo(w * .5, -12, w * .04, h * .25)
      ..close();

    canvas.drawPath(path, glow);
    canvas.drawPath(path, paint);

    final border = Paint()
      ..color = Colors.white.withOpacity(.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawPath(path, border);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
