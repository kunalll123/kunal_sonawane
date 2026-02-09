import 'package:get/get.dart';
import 'package:playymate/app/services/localization_service/localization_service.dart';

class LanguageController extends GetxController {
  final LocalizationService _localizationService = Get.find();

  RxString selectedCode = 'en'.obs;
  RxList<Map<String, String>> languages = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();

    selectedCode.value = _localizationService.getCurrentLanguageCode();
    languages.value = _localizationService.getSupportedLanguages();
  }

  Future<void> selectLanguage(String code) async {
    selectedCode.value = code;
    await _localizationService.updateLanguage(code);
  }

  //   void continueFlow() {
  //  //   Get.to(() => const Onboarding3Screen());
  //   }

  String getLanguageName(String code) {
    return languages.firstWhere((e) => e['code'] == code)['name']!;
  }

  String getFlagAsset(String code) {
    switch (code) {
      case 'hi':
        return 'assets/others/french.png';
      case 'mr':
        return 'assets/others/hindi.png';
      case 'en':
      default:
        return 'assets/others/korean.png';
    }
  }

  /// ✅ THIS WAS MISSING — navigation method
  void continueFlow() {
    print("Continue pressed");
    Get.toNamed('/onboarding3');
  }
}
