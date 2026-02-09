import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHandlersService extends GetxService {
  Future<PermissionHandlersService> init() async {
    return this;
  }

  Future<PermissionStatus> requestPermission(Permission permission) async {
    return await permission.request();
  }

  Future<PermissionStatus> checkPermission(Permission permission) async {
    return await permission.status;
  }

  Future<bool> isPermissionGranted(Permission permission) async {
    return await permission.isGranted;
  }

  Future<bool> isPermissionDenied(Permission permission) async {
    return await permission.isDenied;
  }

  Future<bool> isPermissionPermanentlyDenied(Permission permission) async {
    return await permission.isPermanentlyDenied;
  }

  Future<void> openAppSettings() async {
    await openAppSettings();
  }

  // Specific permission methods
  Future<PermissionStatus> requestLocationPermission() async {
    return await requestPermission(Permission.location);
  }

  Future<PermissionStatus> requestCameraPermission() async {
    return await requestPermission(Permission.camera);
  }

  Future<PermissionStatus> requestStoragePermission() async {
    return await requestPermission(Permission.storage);
  }

  Future<PermissionStatus> requestNotificationPermission() async {
    return await requestPermission(Permission.notification);
  }
}
