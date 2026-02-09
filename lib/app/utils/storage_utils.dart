import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Utility functions for local storage operations using SharedPreferences
class StorageUtils {
  static SharedPreferences? _prefs;

  /// Initialize SharedPreferences instance
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Get SharedPreferences instance (ensure init() is called first)
  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw Exception('StorageUtils not initialized. Call init() first.');
    }
    return _prefs!;
  }

  /// Save string value
  static Future<bool> saveString(String key, String value) async {
    return await _instance.setString(key, value);
  }

  /// Get string value
  static String? getString(String key, {String? defaultValue}) {
    return _instance.getString(key) ?? defaultValue;
  }

  /// Save integer value
  static Future<bool> saveInt(String key, int value) async {
    return await _instance.setInt(key, value);
  }

  /// Get integer value
  static int? getInt(String key, {int? defaultValue}) {
    return _instance.getInt(key) ?? defaultValue;
  }

  /// Save double value
  static Future<bool> saveDouble(String key, double value) async {
    return await _instance.setDouble(key, value);
  }

  /// Get double value
  static double? getDouble(String key, {double? defaultValue}) {
    return _instance.getDouble(key) ?? defaultValue;
  }

  /// Save boolean value
  static Future<bool> saveBool(String key, bool value) async {
    return await _instance.setBool(key, value);
  }

  /// Get boolean value
  static bool? getBool(String key, {bool? defaultValue}) {
    return _instance.getBool(key) ?? defaultValue;
  }

  /// Save list of strings
  static Future<bool> saveStringList(String key, List<String> value) async {
    return await _instance.setStringList(key, value);
  }

  /// Get list of strings
  static List<String>? getStringList(String key, {List<String>? defaultValue}) {
    return _instance.getStringList(key) ?? defaultValue;
  }

  /// Save object as JSON string
  static Future<bool> saveObject(String key, Map<String, dynamic> value) async {
    final jsonString = jsonEncode(value);
    return await saveString(key, jsonString);
  }

  /// Get object from JSON string
  static Map<String, dynamic>? getObject(String key) {
    final jsonString = getString(key);
    if (jsonString == null) return null;

    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Save list of objects as JSON string
  static Future<bool> saveObjectList(
    String key,
    List<Map<String, dynamic>> value,
  ) async {
    final jsonString = jsonEncode(value);
    return await saveString(key, jsonString);
  }

  /// Get list of objects from JSON string
  static List<Map<String, dynamic>>? getObjectList(String key) {
    final jsonString = getString(key);
    if (jsonString == null) return null;

    try {
      final decoded = jsonDecode(jsonString) as List<dynamic>;
      return decoded.map((item) => item as Map<String, dynamic>).toList();
    } catch (e) {
      return null;
    }
  }

  /// Check if key exists
  static bool containsKey(String key) {
    return _instance.containsKey(key);
  }

  /// Remove value by key
  static Future<bool> remove(String key) async {
    return await _instance.remove(key);
  }

  /// Clear all stored values
  static Future<bool> clear() async {
    return await _instance.clear();
  }

  /// Get all keys
  static Set<String> getKeys() {
    return _instance.getKeys();
  }

  /// Get all stored values
  static Map<String, dynamic> getAll() {
    final keys = getKeys();
    final Map<String, dynamic> allData = {};

    for (final key in keys) {
      allData[key] = _instance.get(key);
    }

    return allData;
  }

  /// Save user token
  static Future<bool> saveUserToken(String token) async {
    return await saveString('user_token', token);
  }

  /// Get user token
  static String? getUserToken() {
    return getString('user_token');
  }

  /// Save user data
  static Future<bool> saveUserData(Map<String, dynamic> userData) async {
    return await saveObject('user_data', userData);
  }

  /// Get user data
  static Map<String, dynamic>? getUserData() {
    return getObject('user_data');
  }

  /// Save app settings
  static Future<bool> saveAppSettings(Map<String, dynamic> settings) async {
    return await saveObject('app_settings', settings);
  }

  /// Get app settings
  static Map<String, dynamic>? getAppSettings() {
    return getObject('app_settings');
  }

  /// Save last known location
  static Future<bool> saveLastLocation(
    double latitude,
    double longitude,
  ) async {
    final locationData = {
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': DateTime.now().toIso8601String(),
    };
    return await saveObject('last_location', locationData);
  }

  /// Get last known location
  static Map<String, dynamic>? getLastLocation() {
    return getObject('last_location');
  }

  /// Save theme preference
  static Future<bool> saveThemeMode(String themeMode) async {
    return await saveString('theme_mode', themeMode);
  }

  /// Get theme preference
  static String getThemeMode({String defaultMode = 'system'}) {
    return getString('theme_mode', defaultValue: defaultMode)!;
  }

  /// Save language preference
  static Future<bool> saveLanguage(String languageCode) async {
    return await saveString('language', languageCode);
  }

  /// Get language preference
  static String getLanguage({String defaultLanguage = 'en'}) {
    return getString('language', defaultValue: defaultLanguage)!;
  }

  /// Save first launch flag
  static Future<bool> saveFirstLaunch(bool isFirstLaunch) async {
    return await saveBool('first_launch', isFirstLaunch);
  }

  /// Check if first launch
  static bool isFirstLaunch({bool defaultValue = true}) {
    return getBool('first_launch', defaultValue: defaultValue)!;
  }

  /// Save login status
  static Future<bool> saveLoginStatus(bool isLoggedIn) async {
    return await saveBool('is_logged_in', isLoggedIn);
  }

  /// Get login status
  static bool isLoggedIn({bool defaultValue = false}) {
    return getBool('is_logged_in', defaultValue: defaultValue)!;
  }

  /// Save onboarding completion status
  static Future<bool> saveOnboardingCompleted(bool completed) async {
    return await saveBool('onboarding_completed', completed);
  }

  /// Check if onboarding is completed
  static bool isOnboardingCompleted({bool defaultValue = false}) {
    return getBool('onboarding_completed', defaultValue: defaultValue)!;
  }

  /// Save notification settings
  static Future<bool> saveNotificationSettings(
    Map<String, bool> settings,
  ) async {
    return await saveObject('notification_settings', settings);
  }

  /// Get notification settings
  static Map<String, dynamic>? getNotificationSettings() {
    return getObject('notification_settings');
  }

  /// Save cache data with expiration
  static Future<bool> saveCacheData(
    String key,
    dynamic data, {
    Duration? expiration,
  }) async {
    final cacheData = {
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
      'expiration': expiration?.inSeconds,
    };
    return await saveObject('cache_$key', cacheData);
  }

  /// Get cache data with expiration check
  static dynamic getCacheData(String key) {
    final cacheData = getObject('cache_$key');
    if (cacheData == null) return null;

    final timestamp = DateTime.parse(cacheData['timestamp']);
    final expiration = cacheData['expiration'];

    if (expiration != null) {
      final expirationTime = timestamp.add(Duration(seconds: expiration));
      if (DateTime.now().isAfter(expirationTime)) {
        remove('cache_$key');
        return null;
      }
    }

    return cacheData['data'];
  }

  /// Clear cache data
  static Future<bool> clearCache() async {
    final keys = getKeys();
    final cacheKeys = keys.where((key) => key.startsWith('cache_')).toList();

    for (final key in cacheKeys) {
      await remove(key);
    }

    return true;
  }

  /// Get storage usage information
  static Map<String, dynamic> getStorageInfo() {
    final keys = getKeys();
    final totalKeys = keys.length;
    final cacheKeys = keys.where((key) => key.startsWith('cache_')).toList();
    final userKeys = keys.where((key) => key.startsWith('user_')).toList();
    final appKeys = keys.where((key) => key.startsWith('app_')).toList();

    return {
      'total_keys': totalKeys,
      'cache_keys': cacheKeys.length,
      'user_keys': userKeys.length,
      'app_keys': appKeys.length,
      'other_keys':
          totalKeys - cacheKeys.length - userKeys.length - appKeys.length,
    };
  }
}
