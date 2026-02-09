import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:playymate/app/modules/verification/controller/photo_verification_controller.dart';

class PersonalVerification6Screen extends GetView<PhotoVerificationController> {
  const PersonalVerification6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// TITLE (unchanged)
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "Add a Profile ",
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 32,
                        ),
                      ),
                      TextSpan(
                        text: "Photo",
                        style: GoogleFonts.playfairDisplay(
                          color: const Color.fromRGBO(255, 77, 0, 1),
                          fontWeight: FontWeight.w700,
                          fontSize: 32,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "Add a photo to personalize your profile and\nmake your experience more engaging.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 28),

                /// MAIN PROFILE PHOTO
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    GestureDetector(
                      onTap: controller.pickMainImage,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromRGBO(239, 58, 255, 1),
                              Color.fromRGBO(255, 131, 25, 1),
                            ],
                          ),
                        ),
                        child: Container(
                          height: 210,
                          width: 210,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Obx(() {
                            final img = controller.mainImage.value;
                            if (img != null) {
                              return Image.file(img, fit: BoxFit.cover);
                            }
                            return Image.asset(
                              "assets/others/avatar.png",
                              height: 30,
                              width: 30,
                            );
                          }),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: -18,
                      right: -18,
                      child: GestureDetector(
                        onTap: controller.pickMainImage,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black,
                          ),
                          child: Container(
                            height: 52,
                            width: 52,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  Color.fromRGBO(221, 53, 98, 1),
                                  Color.fromRGBO(131, 84, 255, 1),
                                ],
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 26),

                /// TWO UPLOAD BOXES
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: _uploadBox(
                          "Upload Photo",
                          controller.extraImage1.value,
                          () => controller.pickExtraImage(1),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _uploadBox(
                          "Upload Photo",
                          controller.extraImage2.value,
                          () => controller.pickExtraImage(2),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100),

                /// BUTTON
                GestureDetector(
                  onTap: controller.continueFlow,
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
                      ),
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

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ===== UPLOAD BOX — UI UNCHANGED =====

  Widget _uploadBox(String text, File? selectedImage, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 158,
        child: GradientDottedBorder(
          radius: 22,
          child: Container(
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0F0F18),
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (selectedImage != null)
                    Positioned.fill(
                      child: Image.file(selectedImage, fit: BoxFit.cover),
                    )
                  else
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 6),
                        Image.asset(
                          "assets/others/avatar.png",
                          height: 54,
                          width: 54,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          text,
                          style: GoogleFonts.poppins(
                            color: const Color.fromRGBO(255, 255, 255, 0.93),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                  if (selectedImage == null)
                    Positioned(
                      top: 80,
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF141421),
                          border: Border.all(width: 1.5, color: Colors.white24),
                        ),
                        child: const Icon(
                          Icons.arrow_upward,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GradientDottedBorder extends StatelessWidget {
  final Widget child;
  final double radius;

  const GradientDottedBorder({
    super.key,
    required this.child,
    this.radius = 22,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _DottedGradientPainter(radius), child: child);
  }
}

class _DottedGradientPainter extends CustomPainter {
  final double radius;
  _DottedGradientPainter(this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final rrect = RRect.fromRectAndRadius(
      rect.deflate(1),
      Radius.circular(radius),
    );

    final path = Path()..addRRect(rrect);

    final dashWidth = 0.5;
    final dashGap = 2;

    final gradient = const LinearGradient(
      colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final metrics = path.computeMetrics().first;

    double distance = 0;

    while (distance < metrics.length) {
      final extractPath = metrics.extractPath(distance, distance + dashWidth);

      final shader = gradient.createShader(rect);
      paint.shader = shader;

      canvas.drawPath(extractPath, paint);
      distance += dashWidth + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
