import 'package:get_storage/get_storage.dart';

class OnboardingService {
  final GetStorage _box = GetStorage();

  static const String _key = "onboarding_seen";

  /// Save onboarding completed
  Future<void> markOnboardingSeen() async {
    await _box.write(_key, true);
  }

  /// Check onboarding completed
  bool isOnboardingSeen() {
    return _box.read(_key) ?? false;
  }
}
