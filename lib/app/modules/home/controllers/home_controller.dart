import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:playymate/app/services/geolocation_service/geolocation_service.dart';
import 'package:playymate/app/services/localization_service/localization_service.dart';
import 'package:playymate/app/utils/storage_utils.dart';

class HomeController extends GetxController {
  final GeolocationService _geolocationService = Get.find<GeolocationService>();
  final LocalizationService _localizationService =
      Get.find<LocalizationService>();

  // Reactive variables
  final Rx<Position?> currentPosition = Rx<Position?>(null);
  final RxBool isLoadingLocation = false.obs;
  final RxString locationError = ''.obs;
  final RxString currentLanguage = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
    getCurrentLocation();
  }

  void _loadSavedLanguage() {
    currentLanguage.value = StorageUtils.getLanguage(defaultLanguage: 'en');
  }

  Future<void> getCurrentLocation() async {
    try {
      isLoadingLocation.value = true;
      locationError.value = '';

      final position = await _geolocationService.getCurrentPosition();
      if (position != null) {
        currentPosition.value = position;
        // Save location to storage
        await StorageUtils.saveLastLocation(
          position.latitude,
          position.longitude,
        );
      } else {
        locationError.value = 'location_error'.tr;
      }
    } catch (e) {
      locationError.value = 'location_error'.tr;
    } finally {
      isLoadingLocation.value = false;
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    await _localizationService.updateLanguage(languageCode);
    currentLanguage.value = languageCode;
    update(); // Trigger UI update
  }

  String getCurrentLanguageName() {
    return _localizationService.getCurrentLanguageName();
  }

  List<Map<String, String>> getSupportedLanguages() {
    return _localizationService.getSupportedLanguages();
  }
}
