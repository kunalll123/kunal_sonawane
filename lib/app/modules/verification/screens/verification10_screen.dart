import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/verification10_controller.dart';

class PersonalVerification10Screen extends GetView<Verification10Controller> {
  const PersonalVerification10Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(color: Colors.white),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const SizedBox(height: 40),

              /// ===== TITLE (UNCHANGED) =====
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    const TextSpan(
                      text: "Enter Your ",
                      style: TextStyle(color: Colors.white),
                    ),
                    const TextSpan(
                      text: "Adhar ",
                      style: TextStyle(color: Color.fromRGBO(255, 131, 25, 1)),
                    ),
                    WidgetSpan(
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            Color.fromRGBO(239, 58, 255, 1),
                            Color.fromRGBO(255, 131, 25, 1),
                          ],
                        ).createShader(bounds),
                        child: Text(
                          "Number",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Text(
                "We have sent the OTP to your aadhar\nnumber",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: const Color(0xFF7A7A7A),
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 28),

              /// ===== INPUT (ONLY CONTROLLER ADDED) =====
              Container(
                padding: const EdgeInsets.all(1.5),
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
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151515),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    controller: controller.aadharCtrl,
                    keyboardType: TextInputType.number,
                    maxLength: 16,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      counterText: "",
                      hintText: "Enter your 16 Digit Aadhar Number",
                      hintStyle: TextStyle(color: Colors.white54),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              /// ===== BUTTON (CALL CONTROLLER) =====
              GestureDetector(
                onTap: controller.verifyAadhar,
                child: Container(
                  height: 58,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    gradient: const LinearGradient(
                      colors: [
                        Color.fromRGBO(239, 58, 255, 1),
                        Color.fromRGBO(255, 131, 25, 1),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Verify Aadhar",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
