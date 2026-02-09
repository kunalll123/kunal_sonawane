import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import 'package:playymate/app/routes/app_pages.dart';

class Onboarding3Controller extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void onInit() {
    super.onInit();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 28),
    )..repeat();
  }

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }

  void goNext() {
    Get.offNamed(Routes.ONBOARDING4);
  }

  double getAngle() => controller.value * 2 * pi;
}
