import 'package:get/get.dart';

class SportsController extends GetxController {
  final maxSelection = 3;

  RxInt bottomIndex = 0.obs;

  final bottomTabs = ["SPORTS", "HOBBIES", "TIES"];

  void selectBottom(int i) {
    bottomIndex.value = i;
  }

  RxInt wheelIndex = 0.obs;

  void setWheelIndex(int i) {
    wheelIndex.value = i;
  }

  RxList<String> selectedSports = <String>[].obs;

  final sportsList = [
    "Cricket",
    "Football",
    "Badminton",
    "Volleyball",
    "Basketball",
    "Skating",
    "Water Games",
    "Card Games",
    "Motor Sports",
    "Pickle Ball",
  ];

  void toggleSport(String sport) {
    if (selectedSports.contains(sport)) {
      selectedSports.remove(sport);
    } else {
      if (selectedSports.length < maxSelection) {
        selectedSports.add(sport);
      } else {
        Get.snackbar(
          "Limit Reached",
          "You can select only 3 sports",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }
}
