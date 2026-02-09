import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/onboarding3_controller.dart';

class Onboarding3Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Onboarding3Controller>(() => Onboarding3Controller());
  }
}
