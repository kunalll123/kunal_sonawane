import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class ProfileSetupController extends GetxController {
  final educationCtrl = TextEditingController();
  final hometownCtrl = TextEditingController();
  final qualificationCtrl = TextEditingController();
  final bioCtrl = TextEditingController();

  void save() {
    // later → API call / save model
    Get.toNamed(Routes.VERIFICATION_9);
  }

  void skip() {
    Get.toNamed(Routes.VERIFICATION_9);
  }

  @override
  void onClose() {
    educationCtrl.dispose();
    hometownCtrl.dispose();
    qualificationCtrl.dispose();
    bioCtrl.dispose();
    super.onClose();
  }
}
