import 'dart:async';
import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/services/OnboardingService.dart';
import 'package:playymate/app/routes/app_pages.dart';

class OnboardingController extends GetxController {
  late final OnboardingService service;

  @override
  void onInit() {
    super.onInit();

    print("OnboardingController INIT");

    service = Get.find<OnboardingService>(); // safer here

    Timer(const Duration(seconds: 1), () {
      Get.offNamed(Routes.LANGUAGE);
    });
  }
}
