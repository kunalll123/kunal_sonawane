import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:playymate/app/modules/login/controller/login_start_controller.dart';

class LoginStartScreen extends GetView<LoginStartController> {
  const LoginStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final burst = controller.burstController;
    final float = controller.floatController;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 24),

              Image.asset("assets/others/onb2.png", height: 60),

              const SizedBox(height: 30),

              /// FLOAT + BURST — unchanged
              AnimatedBuilder(
                animation: float,
                builder: (_, __) {
                  final floatY = sin(float.value * pi * 2) * 12;
                  return Transform.translate(
                    offset: Offset(0, floatY),
                    child: _burstField(burst),
                  );
                },
              ),

              const SizedBox(height: 30),

              /// TITLE — font only changed
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                    ),
                    children: [
                      TextSpan(
                        text: "Find Your People,\nPlay your ",
                        style: TextStyle(color: Colors.white),
                      ),
                      TextSpan(
                        text: "Vibe",
                        style: TextStyle(color: Color(0xFFFF4D00)),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 36),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    _buttonGradient("Continue with Phone"),
                    const SizedBox(height: 16),
                    _buttonDark(
                      "Continue with Google",
                      "assets/others/google.png",
                    ),
                    const SizedBox(height: 16),
                    _buttonDark(
                      "Continue with Facebook",
                      "assets/others/facebook.png",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Already Have an Account? Sign in",
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // ===== BURST FIELD — UNCHANGED =====

  Widget _burstField(AnimationController burst) {
    return SizedBox(
      width: 340,
      height: 340,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(.10),
                  blurRadius: 70,
                  spreadRadius: 18,
                ),
              ],
            ),
          ),

          Container(
            height: 96,
            width: 96,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.white, Color(0xFFEDEDED)],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: ClipOval(
                child: Image.asset(
                  "assets/others/login1.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          _burstAvatar(burst, 0, 150, 26, "assets/others/login2.jpg"),
          _burstAvatar(burst, 40, 120, 25, "assets/others/login3.jpg"),
          _burstAvatar(burst, 180, 140, 28, "assets/others/login4.png"),
          _burstAvatar(burst, 300, 125, 18, "assets/others/login5.jpg"),
          _burstAvatar(burst, 250, 135, 30, "assets/others/login7.jpg"),
          _burstAvatar(burst, 120, 120, 28, "assets/others/login6.png"),
        ],
      ),
    );
  }

  Widget _burstAvatar(
    AnimationController burst,
    double deg,
    double dist,
    double radius,
    String asset,
  ) {
    final rad = deg * pi / 180;

    return AnimatedBuilder(
      animation: burst,
      builder: (_, __) {
        final t = burst.value;

        return Transform.translate(
          offset: Offset(cos(rad) * dist * t, sin(rad) * dist * t),
          child: Opacity(
            opacity: t,
            child: Transform.scale(
              scale: .5 + (.5 * t),
              child: CircleAvatar(
                radius: radius,
                backgroundImage: AssetImage(asset),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buttonGradient(String text) {
    return GestureDetector(
      onTap: controller.goPhoneLogin,
      child: Container(
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [
              Color.fromRGBO(239, 58, 255, 1),
              Color.fromRGBO(255, 131, 25, 1),
            ],
          ),
        ),
        child: const Center(
          child: Text(
            "Continue with Phone",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  Widget _buttonDark(String text, String icon) {
    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(icon, width: 22),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
