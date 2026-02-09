import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppVersionService extends GetxService {
  late PackageInfo _packageInfo;

  Future<AppVersionService> init() async {
    _packageInfo = await PackageInfo.fromPlatform();
    return this;
  }

  String get appVersion => _packageInfo.version;
  String get buildNumber => _packageInfo.buildNumber;
  String get appName => _packageInfo.appName;
  String get packageName => _packageInfo.packageName;
}
