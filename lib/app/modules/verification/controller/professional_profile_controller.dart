import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class ProfessionalProfileController extends GetxController {
  final jobTitleCtrl = TextEditingController();
  final companyCtrl = TextEditingController();
  final industryCtrl = TextEditingController();
  final experienceCtrl = TextEditingController();
  final bioCtrl = TextEditingController();

  void save() {
    // later → send to API
    Get.toNamed(Routes.VERIFICATION_9);
  }

  void skip() {
    Get.toNamed(Routes.VERIFICATION_9);
  }

  @override
  void onClose() {
    jobTitleCtrl.dispose();
    companyCtrl.dispose();
    industryCtrl.dispose();
    experienceCtrl.dispose();
    bioCtrl.dispose();
    super.onClose();
  }
}
