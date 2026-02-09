import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/verification/controller/parent_consent_controller.dart';

class PersonalVerification2Screen extends GetView<ParentConsentController> {
  const PersonalVerification2Screen({super.key});

  LinearGradient get _titleGradient => const LinearGradient(
    colors: [Color.fromRGBO(239, 58, 255, 1), Color.fromRGBO(255, 131, 25, 1)],
  );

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

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              /// TITLE — gradient unchanged
              ShaderMask(
                shaderCallback: (b) => _titleGradient.createShader(b),
                child: const Text(
                  "Parent Consent",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "To continue using Playymate, we need permission "
                "from a parent or guardian. This helps us keep "
                "the experience safe and age-appropriate.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "Your information is secure and never shared.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF697586), fontSize: 12),
              ),

              const SizedBox(height: 36),

              /// CHECKBOX — reactive
              Obx(
                () => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Transform.scale(
                      scale: 1.1,
                      child: Checkbox(
                        value: controller.consent.value,
                        activeColor: const Color(0xFFFF4D00),
                        checkColor: Colors.white,
                        side: const BorderSide(color: Colors.white38),
                        onChanged: controller.toggleConsent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        "I am parent or legal guardian and I give consent",
                        style: TextStyle(
                          color: Color(0xFFC5C5C5),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              /// BUTTON — UI identical
              Obx(
                () => GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: controller.continueFlow,
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: _titleGradient,
                      boxShadow: [
                        if (controller.consent.value)
                          BoxShadow(
                            color: Colors.orange.withOpacity(.35),
                            blurRadius: 18,
                          ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        "Give Consent",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "By continuing, you agree to Playmate’s Term & Privacy Policy.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38, fontSize: 11),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
