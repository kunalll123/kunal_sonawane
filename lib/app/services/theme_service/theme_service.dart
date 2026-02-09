import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/storage_utils.dart';

/// Enum for different theme types
enum ThemeType { light, dark, blue, green }

/// Theme service using GetX for state management
class ThemeService extends GetxService {
  static const String _themeKey = 'selected_theme';

  /// Reactive theme type
  final Rx<ThemeType> currentTheme = ThemeType.light.obs;

  /// Reactive theme data
  final Rx<ThemeData> themeData = _getThemeData(ThemeType.light).obs;

  Future<ThemeService> init() async {
    // Initialize storage
    await StorageUtils.init();

    // Load saved theme
    final savedThemeIndex = StorageUtils.getInt(_themeKey);
    if (savedThemeIndex != null &&
        savedThemeIndex >= 0 &&
        savedThemeIndex < ThemeType.values.length) {
      currentTheme.value = ThemeType.values[savedThemeIndex];
      themeData.value = _getThemeData(currentTheme.value);
    }

    return this;
  }

  /// Get theme data based on theme type
  static ThemeData _getThemeData(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return _lightTheme;
      case ThemeType.dark:
        return _darkTheme;
      case ThemeType.blue:
        return _blueTheme;
      case ThemeType.green:
        return _greenTheme;
    }
  }

  /// Switch to a specific theme
  void switchTheme(ThemeType themeType) {
    currentTheme.value = themeType;
    themeData.value = _getThemeData(themeType);

    // Save to storage
    StorageUtils.saveInt(_themeKey, themeType.index);

    // Update GetX theme
    Get.changeTheme(themeData.value);
  }

  /// Toggle between light and dark themes
  void toggleTheme() {
    final newTheme = currentTheme.value == ThemeType.light
        ? ThemeType.dark
        : ThemeType.light;
    switchTheme(newTheme);
  }

  /// Get current theme type
  ThemeType getCurrentTheme() => currentTheme.value;

  /// Get current theme data
  ThemeData getCurrentThemeData() => themeData.value;

  /// Check if current theme is dark
  bool isDarkTheme() => currentTheme.value == ThemeType.dark;

  /// Get theme name for display
  String getThemeName(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return 'Light';
      case ThemeType.dark:
        return 'Dark';
      case ThemeType.blue:
        return 'Blue';
      case ThemeType.green:
        return 'Green';
    }
  }

  /// Get all available themes
  List<ThemeType> getAvailableThemes() => ThemeType.values;

  /// Get theme icon (for UI display)
  IconData getThemeIcon(ThemeType themeType) {
    switch (themeType) {
      case ThemeType.light:
        return Icons.light_mode;
      case ThemeType.dark:
        return Icons.dark_mode;
      case ThemeType.blue:
        return Icons.palette;
      case ThemeType.green:
        return Icons.nature;
    }
  }

  /// Light theme definition
  static final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.black87,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.black87,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
  );

  /// Dark theme definition
  static final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.blueGrey,
    scaffoldBackgroundColor: Colors.grey[900],
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey[850],
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );

  /// Blue theme definition
  static final ThemeData _blueTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.indigo,
    scaffoldBackgroundColor: Colors.blue[50],
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.indigo,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.indigo,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
  );

  /// Green theme definition
  static final ThemeData _greenTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.green,
    scaffoldBackgroundColor: Colors.green[50],
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.green,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Colors.green,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
  );
}
