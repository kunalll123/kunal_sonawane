import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class Onboarding4Controller extends GetxController {
  final PageController pageController = PageController();

  RxInt pageIndex = 0.obs;
  RxBool isNextActive = false.obs;

  Timer? timer;

  final pages = const [
    OnboardData(
      image: "assets/others/vr5.png",
      whiteTitle: "From'Virtual to ",
      redTitle: "Reality.",
      subtitle: "Turn your interests into real experiences.",
      borderColor: Color(0xFFFF4D00),
    ),
    OnboardData(
      image: "assets/others/vr6.png",
      whiteTitle: "Play. ",
      redTitle: "Connect. Learn.",
      subtitle: "Build communities, join events, and meet playmates.",
      borderColor: Color(0xFF9B4DFF),
    ),
    OnboardData(
      image: "assets/others/vr7.png",
      whiteTitle: "Live Your ",
      redTitle: "Journey",
      subtitle: "Build communities, join events, and meet playmates.",
      borderColor: Color(0xFFFFB300),
    ),
    OnboardData(
      image: "assets/others/vr8.png",
      whiteTitle: "Grow Your ",
      redTitle: "Skills",
      subtitle: "Build communities, join events, and meet playmates.",
      borderColor: Color(0xFFFFB300),
    ),
    OnboardData(
      image: "assets/others/vr3.png",
      whiteTitle: "Start Your ",
      redTitle: "Journey",
      subtitle: "Let’s get moving.",
      borderColor: Color(0xFF00D4FF),
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    startAutoSlide();
  }

  void startAutoSlide() {
    timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!pageController.hasClients) return;

      if (pageIndex.value < pages.length - 1) {
        pageIndex.value++;
      } else {
        pageIndex.value = 0;
      }

      pageController.animateToPage(
        pageIndex.value,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  void onPageChanged(int i) {
    pageIndex.value = i;
  }

  void nextPage() {
    isNextActive.toggle();

    if (pageController.hasClients) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void goLast() {
    Get.offNamed(Routes.ONBOARDING8);
  }

  @override
  void onClose() {
    timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}

class OnboardData {
  final String image;
  final String whiteTitle;
  final String redTitle;
  final String subtitle;
  final Color? borderColor;

  const OnboardData({
    required this.image,
    required this.whiteTitle,
    required this.redTitle,
    required this.subtitle,
    this.borderColor,
  });
}
