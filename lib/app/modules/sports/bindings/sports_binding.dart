import 'package:get/get.dart';
import 'package:playymate/app/modules/sports/controller/sports_controller.dart';

class SportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SportsController());
  }
}
