import 'package:get/get.dart';

import '../services/cached_network_image_service/cached_network_image_service.dart';
import '../services/localization_service/localization_service.dart';
import '../services/media_viewer_service/media_viewer_service.dart';
import '../services/pop_scope_service/pop_scope_service.dart';
import '../services/url_launcher_service/url_launcher_service.dart';

class PageInitialWrapper {
  static Future<void> initServices() async {
    // Initialize all PageInitial services
    await Get.putAsync(() => LocalizationService().init());
    await Get.putAsync(() => PopScopeService().init());
    await Get.putAsync(() => CachedNetworkImageService().init());
    await Get.putAsync(() => MediaViewerService().init());
    await Get.putAsync(() => UrlLauncherService().init());
  }

  // Getters for easy access to services
  static LocalizationService get localization =>
      Get.find<LocalizationService>();
  static PopScopeService get popScope => Get.find<PopScopeService>();
  static CachedNetworkImageService get cachedImage =>
      Get.find<CachedNetworkImageService>();
  static MediaViewerService get mediaViewer => Get.find<MediaViewerService>();
  static UrlLauncherService get urlLauncher => Get.find<UrlLauncherService>();
}
