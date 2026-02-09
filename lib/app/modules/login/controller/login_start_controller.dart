import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginStartController extends GetxController
    with GetTickerProviderStateMixin {
  late AnimationController burstController;
  late AnimationController floatController;

  @override
  void onInit() {
    super.onInit();

    burstController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  void goPhoneLogin() {
    Get.toNamed(Routes.LOGIN_PHONE);
  }

  @override
  void onClose() {
    burstController.dispose();
    floatController.dispose();
    super.onClose();
  }
}
