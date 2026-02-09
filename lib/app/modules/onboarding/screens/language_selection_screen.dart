import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/language_controller.dart';
import 'package:playymate/app/modules/onboarding/widgets/language_card.dart';

class LanguageSelectionScreen extends GetView<LanguageController> {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  const Text(
                    "Choose the language",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Select your preferred language below. This helps us serve you better.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "You Selected",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// ✅ Selected Card
                  Obx(() {
                    final code = controller.selectedCode.value;
                    return LanguageCard(
                      flagAsset: controller.getFlagAsset(code),
                      name: controller.getLanguageName(code),
                      isSelected: true,
                    );
                  }),

                  const SizedBox(height: 20),

                  const Text(
                    "All Languages",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// ✅ Only 3 languages from service
                  Expanded(
                    child: Obx(
                      () => ListView(
                        children: controller.languages.map((lang) {
                          final code = lang['code']!;

                          return GestureDetector(
                            onTap: () => controller.selectLanguage(code),
                            child: LanguageCard(
                              flagAsset: controller.getFlagAsset(code),
                              name: lang['name']!,
                              isSelected: controller.selectedCode.value == code,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  /// Continue Button — unchanged
                  GestureDetector(
                    onTap: controller.continueFlow,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF00E1), Color(0xFFFF0303)],
                          ),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: ElevatedButton(
                          onPressed: controller.continueFlow,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          child: const Text(
                            "Continue",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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
