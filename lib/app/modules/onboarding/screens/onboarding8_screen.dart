import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class Onboarding8Screen extends StatelessWidget {
  const Onboarding8Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            /// PLAYMATE LOGO — unchanged
            Image.asset("assets/others/onb1.png", height: 85, width: 169),

            const SizedBox(height: 30),

            /// GLOW CARD — unchanged
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.35, 0.7, 1.0],
                        colors: [
                          Color.fromRGBO(73, 67, 237, 0.89),
                          Color(0xFF1A0F2E),
                          Color(0xFF1A0F2E),
                          Color(0xFF06040C),
                        ],
                      ),
                      border: Border.all(color: Colors.white24, width: 1),
                    ),

                    child: Stack(
                      children: [
                        /// top glow layer — unchanged
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 130,
                          child: Container(
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(22),
                              ),
                            ),
                          ),
                        ),

                        /// inner shade — unchanged
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(.55),
                                  blurRadius: 36,
                                  spreadRadius: -18,
                                  offset: const Offset(0, 22),
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// ORIGINAL CONTENT — unchanged layout
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 8),

                            RichText(
                              textAlign: TextAlign.center,
                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Build You Perfect ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 30,
                                      color: Colors.white,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Playmate ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 30,
                                      color: Color(0xFFFF3DBA),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Experience!",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 30,
                                      color: Colors.white,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            const Text(
                              "Share a little about yourself to get better matches and recommendations.\nYour data is always safe and never shared.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 16,
                                color: Color.fromRGBO(166, 166, 166, 1),
                              ),
                            ),

                            const SizedBox(height: 26),

                            /// BUTTON — only navigation changed
                            GestureDetector(
                              onTap: () {
                                Get.offNamed(Routes.LOGIN_START);
                              },
                              child: Container(
                                height: 52,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color.fromRGBO(239, 58, 255, 1),
                                      Color.fromRGBO(255, 131, 25, 1),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.pinkAccent.withOpacity(.5),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Text(
                                    "Get Started",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
