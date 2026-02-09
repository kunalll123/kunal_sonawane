import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginOtpController extends GetxController {
  final ctrls = List.generate(5, (_) => TextEditingController());

  void onDigitChanged(String v, int i) {
    if (v.length == 1 && i < 4) {
      Get.focusScope?.nextFocus();
    }
  }

  void verifyOtp() {
    // later → call auth service verify
    Get.toNamed(Routes.LOGIN_EMAIL);
  }

  void resendCode() {
    // later → resend OTP service
  }

  @override
  void onClose() {
    for (final c in ctrls) {
      c.dispose();
    }
    super.onClose();
  }
}
