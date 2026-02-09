import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/routes/app_pages.dart';
import 'app/services/app_version_service/app_version_service.dart';
import 'app/services/no_internet_service/no_internet_service.dart';
import 'app/services/geolocation_service/geolocation_service.dart';
import 'app/services/permission_handlers_service/permission_handlers_service.dart';
import 'app/translations/translations.dart';
import 'app/wrappers/page_initial_wrapper.dart';
// import 'app/services/notification_service/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // Initialize services
  await Get.putAsync(() => AppVersionService().init());
  await Get.putAsync(() => NoInternetService().init());
  await Get.putAsync(() => GeolocationService().init());
  await Get.putAsync(() => PermissionHandlersService().init());
  await PageInitialWrapper.initServices();
  // await Get.putAsync(() => NotificationService().init()); // because firebase not provided

  runApp(
    GetMaterialApp(
      title: "app_title".tr,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      translations: AppTranslations(),
      locale: const Locale('en', 'US'), // Default locale
      fallbackLocale: const Locale('en', 'US'),
    ),
  );
}
