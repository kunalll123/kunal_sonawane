import 'package:get/get.dart';
import '../controller/professional_profile_controller.dart';

class ProfessionalProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfessionalProfileController());
  }
}
