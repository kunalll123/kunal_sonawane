import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class Verification7Controller extends GetxController {
  final selectedIndex = (-1).obs;

  final options = const [
    {"title": "Student"},
    {"title": "Working Professional"},
    {"title": "Business Owner"},
    {"title": "Self - Employed"},
    {"title": "Freelancer"},
    {"title": "Other"},
  ];

  /// click on option tile
  void select(int index) {
    selectedIndex.value = index;

    // instant navigation like your old code
    if (index == 0) {
      Get.toNamed(Routes.VERIFICATION_PROFILE); // screen 8
    } else {
      Get.toNamed(Routes.VERIFICATION_PROFESSIONAL); // screen 15
    }
  }

  /// Save button (same logic as your flow)
  void save() {
    if (selectedIndex.value == -1) {
      // skip if nothing selected
      Get.toNamed(Routes.VERIFICATION_9);
      return;
    }

    if (selectedIndex.value == 0) {
      Get.toNamed(Routes.VERIFICATION_PROFILE);
    } else {
      Get.toNamed(Routes.VERIFICATION_PROFESSIONAL);
    }
  }

  /// Skip text button
  void skip() {
    Get.toNamed(Routes.VERIFICATION_9);
  }
}
