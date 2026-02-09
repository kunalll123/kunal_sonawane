import 'package:get/get.dart';
import '../controller/photo_verification_controller.dart';

class PhotoVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PhotoVerificationController>(
      () => PhotoVerificationController(),
    );
  }
}
