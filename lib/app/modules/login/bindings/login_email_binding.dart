import 'package:get/get.dart';
import '../controller/login_email_controller.dart';

class LoginEmailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginEmailController>(() => LoginEmailController());
  }
}
