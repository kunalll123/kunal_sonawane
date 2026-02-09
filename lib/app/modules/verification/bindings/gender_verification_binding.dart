import 'package:get/get.dart';
import '../controller/gender_verification_controller.dart';

class GenderVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GenderVerificationController>(
      () => GenderVerificationController(),
    );
  }
}
