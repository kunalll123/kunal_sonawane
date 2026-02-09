import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class FaceVerificationController extends GetxController {
  void startVerification() {
    Get.toNamed(Routes.VERIFICATION_SUCCESS);
  }
}
