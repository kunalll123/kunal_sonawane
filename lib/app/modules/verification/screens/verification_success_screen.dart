import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/verification_success_controller.dart';

class VerificationSuccessScreen extends GetView<VerificationSuccessController> {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 18,
                  ),
                  onPressed: () => Get.back(),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Container(
              width: 304,
              height: 304,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent, width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset("assets/others/Capa_1.png", fit: BoxFit.cover),
            ),

            const SizedBox(height: 28),

            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [
                  Color.fromRGBO(239, 58, 255, 1),
                  Color.fromRGBO(255, 131, 25, 1),
                ],
              ).createShader(bounds),
              child: const Text(
                "Congratulations!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 14),

            const Text(
              "Your account has been verified\nsuccessfully.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
