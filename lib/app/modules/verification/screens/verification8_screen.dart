import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:playymate/app/modules/verification/controller/profile_setup_controller.dart';
import 'package:playymate/app/routes/app_pages.dart';

class PersonalVerification8Screen extends GetView<ProfileSetupController> {
  const PersonalVerification8Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(color: Colors.white),
        title: Text(
          "Profile setup",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 10, 22, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ===== TITLE =====
                RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "Complete your ",
                        style: GoogleFonts.playfairDisplay(fontSize: 30),
                      ),
                      TextSpan(
                        text: "profile",
                        style: GoogleFonts.playfairDisplay(
                          color: const Color.fromRGBO(255, 77, 0, 1),
                          fontWeight: FontWeight.w700,
                          fontSize: 32,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Help us recommend better playmates for you.\nYou can skip this anytime",
                  style: GoogleFonts.poppins(
                    color: const Color.fromRGBO(166, 166, 166, 1),
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 22),

                _label("Education"),
                _inputBox(
                  hint: "College/ school/ University name",
                  asset: "assets/others/student.png",
                  ctrl: controller.educationCtrl,
                ),

                const SizedBox(height: 18),

                _label("Hometown"),
                _inputBox(
                  hint: "Where are you from?",
                  asset: "assets/others/ion.png",
                  ctrl: controller.hometownCtrl,
                ),

                const SizedBox(height: 18),

                _label("Qualification"),
                _inputBox(
                  hint: "Where do you work?",
                  asset: "assets/others/bsn_own.png",
                  ctrl: controller.qualificationCtrl,
                ),

                const SizedBox(height: 18),

                _label("Bio"),
                _bioBox(
                  hint: "Tell us about yourself...",
                  asset: "assets/others/pencil.png",
                  ctrl: controller.bioCtrl,
                ),

                const SizedBox(height: 28),

                GestureDetector(
                  onTap: controller.save,

                  child: Opacity(
                    opacity: 0.7,
                    child: Container(
                      height: 56,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(239, 58, 255, 1),
                            Color.fromRGBO(255, 131, 25, 1),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Save & Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                Center(
                  child: GestureDetector(
                    onTap: controller.skip,
                    child: Text(
                      "Skip for now",
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  Widget _inputBox({
    required String hint,
    required String asset,
    required TextEditingController ctrl,
  }) {
    return Container(
      height: 56,
      padding: const EdgeInsets.all(1.4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(26, 67, 202, 1),
            Color.fromRGBO(31, 204, 242, 1),
          ],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF151515),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(asset, height: 20),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: ctrl,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white54),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bioBox({
    required String hint,
    required String asset,
    required TextEditingController ctrl,
  }) {
    return Container(
      height: 125,
      padding: const EdgeInsets.all(1.4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(26, 67, 202, 1),
            Color.fromRGBO(31, 204, 242, 1),
          ],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF151515),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(asset, height: 20),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: ctrl,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white38),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
