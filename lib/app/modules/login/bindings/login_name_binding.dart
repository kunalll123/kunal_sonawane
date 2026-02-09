import 'package:get/get.dart';
import '../controller/login_name_controller.dart';

class LoginNameBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginNameController>(() => LoginNameController());
  }
}
