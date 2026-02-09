import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class Verification11Controller extends GetxController {
  final ctrls = List.generate(5, (_) => TextEditingController());

  void onOtpChange(String v, int index) {
    if (v.length == 1 && index < ctrls.length - 1) {
      FocusManager.instance.primaryFocus?.nextFocus();
    }
  }

  String get otp => ctrls.map((e) => e.text).join();

  void verifyOtp() {
    // if (otp.length != 5) {
    //   Get.snackbar(
    //     "Invalid OTP",
    //     "Please enter full verification code",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    Get.toNamed(Routes.FACE_VERIFICATION);
  }

  void resendCode() {
    Get.snackbar(
      "OTP Sent",
      "Verification code resent",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    for (var c in ctrls) {
      c.dispose();
    }
    super.onClose();
  }
}
