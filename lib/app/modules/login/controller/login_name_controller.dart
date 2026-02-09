import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LoginNameController extends GetxController {
  final nameController = TextEditingController();

  void continueNext() {
    final name = nameController.text.trim();

    // later → validation + profile service
    Get.toNamed(Routes.VERIFICATION_GENDER);
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
