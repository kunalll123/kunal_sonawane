import 'package:get/get.dart';
import '../controller/verification11_controller.dart';

class Verification11Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Verification11Controller>(() => Verification11Controller());
  }
}
