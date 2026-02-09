import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:playymate/app/routes/app_pages.dart';

class AgeVerificationController extends GetxController {
  final days = List.generate(31, (i) => i + 1);
  final months = const [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];
  final years = List.generate(40, (i) => 1985 + i);

  RxInt day = 7.obs;
  RxInt monthIndex = 1.obs;
  RxInt year = 2002.obs;

  late FixedExtentScrollController dayCtrl;
  late FixedExtentScrollController monthCtrl;
  late FixedExtentScrollController yearCtrl;

  @override
  void onInit() {
    super.onInit();

    dayCtrl = FixedExtentScrollController(initialItem: day.value - 1);
    monthCtrl = FixedExtentScrollController(initialItem: monthIndex.value);
    yearCtrl = FixedExtentScrollController(
      initialItem: years.indexOf(year.value),
    );
  }

  int get age {
    final now = DateTime.now();
    int a = now.year - year.value;
    if (now.month < monthIndex.value + 1 ||
        (now.month == monthIndex.value + 1 && now.day < day.value)) {
      a--;
    }
    return a;
  }

  void setDay(int i) => day.value = days[i];
  void setMonth(int i) => monthIndex.value = i;
  void setYear(int i) => year.value = years[i];

  void continueFlow() {
    Get.toNamed(Routes.VERIFICATION_PERSONAL2);
  }

  @override
  void onClose() {
    dayCtrl.dispose();
    monthCtrl.dispose();
    yearCtrl.dispose();
    super.onClose();
  }
}
