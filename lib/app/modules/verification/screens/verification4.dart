import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:playymate/app/modules/verification/controller/location_verification_controller.dart';

class PersonalVerification4Screen
    extends GetView<LocationVerificationController> {
  const PersonalVerification4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🗺️ GOOGLE MAP — replaced only this layer
          // GoogleMap(
          //   initialCameraPosition: CameraPosition(
          //     target: controller.initialCenter,
          //     zoom: 14,
          //   ),
          //   onMapCreated: controller.onMapCreated,
          //   myLocationEnabled: false,
          //   zoomControlsEnabled: false,
          // ),

          /// 🔙 BACK BUTTON — SAME
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 12, top: 8),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: Get.back,
              ),
            ),
          ),

          /// 📍 CENTER CARD — SAME UI
          Center(
            child: Container(
              width: 290,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.18),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/others/location_pin.png", height: 128),

                  const Text(
                    "Location",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Allow maps to access your\nlocation while you use the app?",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),

                  const SizedBox(height: 20),

                  /// BUTTON — navigation via GetX
                  GestureDetector(
                    onTap: controller.allowLocation,
                    child: Container(
                      height: 48,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(239, 58, 255, 1),
                            Color.fromRGBO(255, 131, 25, 1),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Allow",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// 🔍 BOTTOM SHEET — SAME UI
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 150,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  Container(
                    width: 60,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [
                          Color.fromRGBO(239, 58, 255, 1),
                          Color.fromRGBO(255, 131, 25, 1),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(239, 58, 255, 1),
                            Color.fromRGBO(255, 131, 25, 1),
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(1.2),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Search location",
                            hintStyle: const TextStyle(color: Colors.white54),
                            border: InputBorder.none,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.asset(
                                "assets/others/search_icon.png",
                              ),
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.asset(
                                "assets/others/filter_icon.png",
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
