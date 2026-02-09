import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:playymate/app/services/geolocation_service/geolocation_service.dart';
import 'package:playymate/app/routes/app_pages.dart';

class LocationVerificationController extends GetxController {
  final GeolocationService _geo = Get.find();

  GoogleMapController? mapController;

  final initialCenter = const LatLng(19.0760, 72.8777);

  @override
  void onInit() {
    super.onInit();
    _moveToUserLocation();
  }

  void onMapCreated(GoogleMapController c) {
    mapController = c;
  }

  Future<void> _moveToUserLocation() async {
    final pos = await _geo.getCurrentPosition();
    if (pos == null) return;

    final latLng = LatLng(pos.latitude, pos.longitude);

    mapController?.animateCamera(CameraUpdate.newLatLngZoom(latLng, 15));
  }

  void allowLocation() {
    Get.toNamed(Routes.VERIFICATION_PHOTO);
  }
}
