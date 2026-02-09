import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:playymate/app/modules/onboarding/controller/onboarding_controller.dart';
import 'package:playymate/app/modules/onboarding/services/OnboardingService.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingService>(() => OnboardingService());
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
