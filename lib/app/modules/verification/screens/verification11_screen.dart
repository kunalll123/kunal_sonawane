import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/verification11_controller.dart';

class PersonalVerification11Screen extends GetView<Verification11Controller> {
  const PersonalVerification11Screen({super.key});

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
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// ===== TITLE =====
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "Verification ",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: "Code",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFF4D00),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// ===== SUBTITLE =====
              Text(
                "Please enter the code we just sent to your registered mobile number to verify your Aadhar number.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: const Color.fromRGBO(105, 117, 134, 1),
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 36),

              /// ===== OTP BOXES =====
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  5,
                  (i) => _OtpBox(
                    controller: controller.ctrls[i],
                    onChanged: (v) => controller.onOtpChange(v, i),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// ===== RESEND =====
              Column(
                children: [
                  const Text(
                    "Didn't receive OTP?",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: controller.resendCode,
                    child: const Text(
                      "Resend code",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              /// ===== VERIFY BUTTON =====
              Container(
                height: 56,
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
                      color: const Color.fromRGBO(
                        0,
                        187,
                        202,
                        0.12,
                      ).withOpacity(.35),
                      blurRadius: 20,
                      spreadRadius: 1,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: TextButton(
                  onPressed: controller.verifyOtp,
                  child: const Text(
                    "Verify",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _OtpBox({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(239, 58, 255, 1),
            Color.fromRGBO(255, 131, 25, 1),
          ],
        ),
      ),
      padding: const EdgeInsets.all(1.2),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(13),
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          maxLength: 1,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          decoration: const InputDecoration(
            counterText: "",
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
