import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/storage_utils.dart';

class LocalizationService extends GetxService {
  static const String languageKey = 'language';
  static const String _defaultLanguage = 'en';

  Future<LocalizationService> init() async {
    await StorageUtils.init();

    // Load saved language or use default
    final savedLanguage = StorageUtils.getLanguage(
      defaultLanguage: _defaultLanguage,
    );
    await updateLanguage(savedLanguage);

    return this;
  }

  Future<void> updateLanguage(String languageCode) async {
    final locale = _getLocaleFromLanguageCode(languageCode);

    // Update GetX locale
    await Get.updateLocale(locale);

    // Save to storage
    await StorageUtils.saveLanguage(languageCode);
  }

  Locale _getLocaleFromLanguageCode(String languageCode) {
    switch (languageCode) {
      case 'hi':
        return const Locale('hi', 'IN');
      case 'mr':
        return const Locale('mr', 'IN');
      case 'en':
      default:
        return const Locale('en', 'US');
    }
  }

  String getCurrentLanguageCode() {
    return StorageUtils.getLanguage(defaultLanguage: _defaultLanguage);
  }

  String getCurrentLanguageName() {
    final code = getCurrentLanguageCode();
    switch (code) {
      case 'hi':
        return 'Hindi';
      case 'mr':
        return 'Marathi';
      case 'en':
      default:
        return 'English';
    }
  }

  List<Map<String, String>> getSupportedLanguages() {
    return [
      {'code': 'en', 'name': 'English', 'native': 'English'},
      {'code': 'hi', 'name': 'Hindi', 'native': 'हिंदी'},
      {'code': 'mr', 'name': 'Marathi', 'native': 'मराठी'},
    ];
  }
}
