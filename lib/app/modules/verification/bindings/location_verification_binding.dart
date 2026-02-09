import 'package:get/get.dart';
import '../controller/location_verification_controller.dart';

class LocationVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocationVerificationController>(
      () => LocationVerificationController(),
    );
  }
}
