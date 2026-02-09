import 'package:get/get.dart';
import '../controller/verification7_controller.dart';

class Verification7Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Verification7Controller());
  }
}
