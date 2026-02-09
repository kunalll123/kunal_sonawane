import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginCodeController extends GetxController {
  final ctrls = List.generate(5, (_) => TextEditingController());

  void onDigitChanged(String v, int i) {
    if (v.length == 1 && i < 4) {
      Get.focusScope?.nextFocus();
    }
  }

  void verifyCode() {
    Get.toNamed(Routes.LOGIN_NAME);
  }

  void resendCode() {
    // hook for service later
  }

  @override
  void onClose() {
    for (final c in ctrls) {
      c.dispose();
    }
    super.onClose();
  }
}
