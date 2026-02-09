import 'package:get/get.dart';
import '../controller/login_code_controller.dart';

class LoginCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginCodeController>(() => LoginCodeController());
  }
}
