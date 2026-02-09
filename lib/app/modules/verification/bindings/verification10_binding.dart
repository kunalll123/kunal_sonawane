import 'package:get/get.dart';
import '../controller/verification10_controller.dart';

class Verification10Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Verification10Controller>(() => Verification10Controller());
  }
}
