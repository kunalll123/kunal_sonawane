import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/login/controller/login_email_controller.dart';

class LoginEmailScreen extends GetView<LoginEmailController> {
  const LoginEmailScreen({super.key});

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
            children: [
              const SizedBox(height: 60),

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
                      text: "Email ",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextSpan(
                      text: "Address",
                      style: TextStyle(color: Color(0xFFFF4D00)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "We'll need your email to stay in touch",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),

              const SizedBox(height: 36),

              /// INPUT — EXACT SAME WIDGET
              _GradientInputField(controller: controller.emailController),

              const SizedBox(height: 90),

              /// BUTTON — same design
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
                  onPressed: controller.continueNext,
                  child: const Text(
                    "Continue",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientInputField extends StatelessWidget {
  final TextEditingController controller;

  const _GradientInputField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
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
          borderRadius: BorderRadius.circular(15),
        ),
        child: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            hintText: "Full Name",
            hintStyle: const TextStyle(color: Colors.white54),

            prefixIcon: Padding(
              padding: const EdgeInsets.all(14),
              child: Image.asset(
                "assets/others/sms.png",
                width: 20,
                height: 20,
                color: Colors.white70,
              ),
            ),

            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}
