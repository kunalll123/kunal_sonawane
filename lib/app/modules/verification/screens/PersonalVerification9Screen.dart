import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/verification9_controller.dart';

class PersonalVerification9Screen extends GetView<Verification9Controller> {
  const PersonalVerification9Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(color: Colors.white),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: const Color.fromRGBO(80, 80, 80, 0.12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// TITLE
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      const TextSpan(text: "Start Your "),
                      TextSpan(
                        text: "KYC",
                        style: GoogleFonts.playfairDisplay(
                          color: Color.fromRGBO(255, 77, 0, 1),
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  "Free users must verify within 30 days\n"
                  "to continue using the app",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Color.fromRGBO(149, 149, 149, 1),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 26),

                Row(
                  children: [
                    /// SKIP
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.skip,

                        child: _borderButton("Skip"),
                      ),
                    ),

                    const SizedBox(width: 14),

                    /// CONTINUE
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.continueKyc,
                        child: _gradientButton("Continue"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _borderButton(String text) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(1.4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: Colors.black,
        ),
        child: Center(
          child: Text(text, style: GoogleFonts.poppins(color: Colors.white)),
        ),
      ),
    );
  }

  Widget _gradientButton(String text) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
        ),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
