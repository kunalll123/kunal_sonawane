import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/login/controller/login_otp_controller.dart';

class LoginOtpScreen extends GetView<LoginOtpController> {
  const LoginOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: Get.back,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// TITLE — font only changed
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                  children: [
                    TextSpan(
                      text: "Enter ",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextSpan(
                      text: "Code",
                      style: TextStyle(color: Color(0xFFFF4D00)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Please enter code we just send to\n+91 99292 77633",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),

              const SizedBox(height: 36),

              /// OTP BOXES — unchanged layout
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  5,
                  (i) => _OtpBox(
                    controller: controller.ctrls[i],
                    onChanged: (v) => controller.onDigitChanged(v, i),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// TIMER — unchanged
              const Column(
                children: [
                  Text(
                    "Enter the code within",
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "00:30",
                    style: TextStyle(
                      color: Color(0xFFFF3B6B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              /// VERIFY BUTTON — unchanged design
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

              const SizedBox(height: 22),

              /// RESEND — unchanged
              Column(
                children: [
                  const Text(
                    "Didn’t receive OTP?",
                    style: TextStyle(color: Colors.white54),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: controller.resendCode,
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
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
