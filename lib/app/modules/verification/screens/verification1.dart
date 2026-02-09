import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/verification/controller/gender_verification_controller.dart';

class GenderVerificationScreen extends GetView<GenderVerificationController> {
  const GenderVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: Get.back,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 40),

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
                    text: "What’s Your ",
                    style: TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: "Gender",
                    style: TextStyle(color: Color(0xFFFF4D00)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Tell Us about your Gender",
              style: TextStyle(color: Colors.white54, fontSize: 14),
            ),

            const SizedBox(height: 36),

            _genderCard(
              label: "Male",
              value: "male",
              asset: "assets/others/verify1.png",
            ),

            const SizedBox(height: 16),

            _genderCard(
              label: "Female",
              value: "female",
              asset: "assets/others/verify2.png",
            ),

            const SizedBox(height: 16),

            _genderCard(label: "Other", value: "other"),
          ],
        ),
      ),
    );
  }

  /// CARD — DESIGN UNCHANGED
  Widget _genderCard({
    required String label,
    required String value,
    String? asset,
  }) {
    return Obx(() {
      final isSelected = controller.selected.value == value;

      return GestureDetector(
        onTap: () => controller.selectGender(value),

        child: Container(
          height: 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [
                Color.fromRGBO(239, 58, 255, 1),
                Color.fromRGBO(255, 131, 25, 1),
              ],
            ),
          ),
          padding: const EdgeInsets.all(1.3),

          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(17),

              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFFFF4D00).withOpacity(.35),
                        blurRadius: 20,
                      ),
                    ]
                  : [],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                if (asset != null) ...[
                  const SizedBox(width: 10),
                  Image.asset(asset, width: 22, height: 22),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }
}
