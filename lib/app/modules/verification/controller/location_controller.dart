import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:playymate/app/routes/app_pages.dart';
import 'package:playymate/app/services/geolocation_service/geolocation_service.dart';

class LocationController extends GetxController {
  final geo = Get.find<GeolocationService>();

  void allow() {
    Get.toNamed(Routes.VERIFICATION_PERSONAL5);
  }
}
