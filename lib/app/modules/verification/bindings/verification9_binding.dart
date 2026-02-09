import 'package:get/get.dart';
import '../controller/verification9_controller.dart';

class Verification9Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Verification9Controller());
  }
}
