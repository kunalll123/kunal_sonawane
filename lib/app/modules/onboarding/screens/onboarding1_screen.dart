import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/onboarding_controller.dart';

class Onboarding1Screen extends GetView<OnboardingController> {
  const Onboarding1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/others/onb1.png', width: screenWidth * 0.28),

              Image.asset('assets/others/onb2.png', width: screenWidth * 0.83),
            ],
          ),
        ),
      ),
    );
  }
}
