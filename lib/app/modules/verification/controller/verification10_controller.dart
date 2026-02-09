import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class Verification10Controller extends GetxController {
  final aadharCtrl = TextEditingController();

  void verifyAadhar() {
    Get.toNamed(Routes.VERIFICATION_11);
  }

  @override
  void onClose() {
    aadharCtrl.dispose();
    super.onClose();
  }
}
