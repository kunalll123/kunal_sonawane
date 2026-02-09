import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/verification/screens/verification6.dart';

class PersonalVerification5Screen extends StatelessWidget {
  const PersonalVerification5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    const location = Offset(0, 0); // fake center

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// 🗺️ MAP PLACEHOLDER (NO API KEY NEEDED)
          Container(
            color: const Color(0xFF202020),
            child: const Center(
              child: Text(
                "Map will appear here\n(API key pending)",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
            ),
          ),

          /// 🔙 BACK BUTTON
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 12, top: 8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: Get.back,
                ),
              ),
            ),
          ),

          /// 📍 FAKE MARKER UI (same design feel)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    "Stieg Avi",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const PersonalVerification6Screen());
                  },
                  child: Image.asset("assets/others/Vector.png", height: 41),
                ),
              ],
            ),
          ),

          /// 🔍 BOTTOM SHEET — unchanged
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 160,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 45,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: const TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Search location...",
                          hintStyle: TextStyle(color: Colors.white38),
                          border: InputBorder.none,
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
