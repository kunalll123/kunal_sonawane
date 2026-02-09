import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class ParentConsentController extends GetxController {
  RxBool consent = false.obs;

  void toggleConsent(bool? v) {
    consent.value = v ?? false;
  }

  void continueFlow() {
    // optional validation later
    Get.toNamed(Routes.VERIFICATION_PERSONAL4);
  }
}
