import 'package:get/get.dart';
import '../controller/age_verification_controller.dart';

class AgeVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AgeVerificationController>(() => AgeVerificationController());
  }
}
