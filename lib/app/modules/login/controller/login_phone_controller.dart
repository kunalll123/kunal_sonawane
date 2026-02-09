import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginPhoneController extends GetxController {
  final phoneController = TextEditingController();

  void continueToOtp() {
    // later: validate + call auth service
    Get.toNamed(Routes.LOGIN_OTP);
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }
}
