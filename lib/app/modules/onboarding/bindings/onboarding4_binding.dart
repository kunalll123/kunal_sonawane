import 'package:get/get.dart';
import '../controller/onboarding4_controller.dart';

class Onboarding4Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Onboarding4Controller>(() => Onboarding4Controller());
  }
}
