import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/onboarding3_controller.dart';

import 'package:playymate/app/modules/onboarding/widgets/orbit_painter.dart';

class Onboarding3Screen extends GetView<Onboarding3Controller> {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              /// ORBIT — UNCHANGED
              Positioned(
                top: 170,
                left: -w * 0.42,
                child: AnimatedBuilder(
                  animation: controller.controller,
                  builder: (_, __) {
                    final angle = controller.controller.value * 2 * pi;

                    return Transform.rotate(
                      angle: angle,
                      child: SizedBox(
                        width: w * 1.15,
                        height: w * 1.15,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: Size.infinite,
                              painter: OrbitPainter(),
                            ),

                            _avatar(
                              angle,
                              top: 250,
                              right: 100,
                              asset: "assets/others/user1.jpg",
                            ),
                            _avatar(
                              angle,
                              top: 210,
                              left: 110,
                              asset: "assets/others/user2.jpg",
                            ),
                            _avatar(
                              angle,
                              bottom: 120,
                              left: 70,
                              asset: "assets/others/user3.jpg",
                            ),
                            _avatar(
                              angle,
                              bottom: 50,
                              right: 150,
                              asset: "assets/others/user4.jpg",
                            ),
                            _avatar(
                              angle,
                              top: 40,
                              left: 280,
                              asset: "assets/others/user3.jpg",
                            ),
                            _avatar(
                              angle,
                              top: 130,
                              left: 240,
                              asset: "assets/others/user2.jpg",
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// TEXT BLOCK — SAME DESIGN — font only changed
              Padding(
                padding: const EdgeInsets.only(left: 20, bottom: 60),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Welcome!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Sports, fitness, fun, food, and friends together.",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),

                    const SizedBox(height: 550),

                    GestureDetector(
                      onTap: controller.goNext,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Container(
                          height: 50,
                          width: 340,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF00CC), Color(0xFFFF4D00)],
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: const Center(
                            child: Text(
                              "Get Started",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// AVATAR — COMPLETELY UNCHANGED
  Widget _avatar(
    double parentAngle, {
    double? top,
    double? bottom,
    double? left,
    double? right,
    required String asset,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedBuilder(
        animation: controller.controller,
        builder: (_, __) {
          final pulse = (sin(controller.controller.value * 2 * pi) + 1) / 2;

          final blur = 10 + pulse * 10;
          final spread = 2 + pulse * 3;
          final opacity = 0.25 + pulse * 0.35;

          return Transform.rotate(
            angle: -parentAngle,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(
                      255,
                      196,
                      175,
                      175,
                    ).withOpacity(opacity),
                    blurRadius: blur,
                    spreadRadius: spread,
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(asset),
              ),
            ),
          );
        },
      ),
    );
  }
}
