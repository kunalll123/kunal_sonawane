import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class VerificationSuccessController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    Future.delayed(const Duration(seconds: 3), () {
      /// remove stack + go next
      Get.offAllNamed(Routes.HOME_PLACEHOLDER);
    });
  }
}
