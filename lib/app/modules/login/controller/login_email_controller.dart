import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginEmailController extends GetxController {
  final emailController = TextEditingController();

  void continueNext() {
    // later → validate + auth service call
    Get.toNamed(Routes.LOGIN_CODE);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
