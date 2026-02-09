import 'package:get/get.dart';
import 'package:playymate/app/modules/verification/controller/verification_success_controller.dart';

class VerificationSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerificationSuccessController>(
      () => VerificationSuccessController(),
    );
  }
}
