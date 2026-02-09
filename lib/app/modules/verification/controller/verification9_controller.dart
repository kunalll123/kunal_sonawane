import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class Verification9Controller extends GetxController {
  /// Skip → where you want to go (change if needed)
  void skip() {
    Get.offAllNamed(Routes.ONBOARDING1);
  }

  /// Continue → Aadhaar screen (Verification 10)
  void continueKyc() {
    Get.toNamed(Routes.VERIFICATION_AADHAR);
  }
}
