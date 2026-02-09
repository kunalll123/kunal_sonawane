import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/language_controller.dart';

class LanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LanguageController>(() => LanguageController());
  }
}
