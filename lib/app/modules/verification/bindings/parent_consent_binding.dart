import 'package:get/get.dart';
import '../controller/parent_consent_controller.dart';

class ParentConsentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentConsentController>(() => ParentConsentController());
  }
}
