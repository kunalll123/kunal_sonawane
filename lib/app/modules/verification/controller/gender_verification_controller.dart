import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class GenderVerificationController extends GetxController {
  RxString selected = ''.obs;

  void selectGender(String value) {
    selected.value = value;

    // ✅ navigate using route → binding will run
    Get.toNamed(Routes.VERIFICATION_AGE);
  }
}
