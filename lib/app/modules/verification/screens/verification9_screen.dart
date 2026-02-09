import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:playymate/app/modules/verification/controller/professional_profile_controller.dart';
import 'package:playymate/app/routes/app_pages.dart';

class PersonalVerification15Screen
    extends GetView<ProfessionalProfileController> {
  const PersonalVerification15Screen({super.key});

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
                      const TextSpan(
                        text: "Complete your ",
                        style: TextStyle(color: Colors.white),
                      ),
                      TextSpan(
                        text: "profile",
                        style: GoogleFonts.playfairDisplay(
                          color: Color.fromRGBO(255, 77, 0, 1),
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
                    color: Colors.white60,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 22),

                _label("Job Title"),
                _inputBox(
                  hint: "eg. Software developer",
                  asset: "assets/others/job.png",
                  ctrl: controller.jobTitleCtrl,
                ),

                const SizedBox(height: 18),

                _label("Current Company Name"),
                _inputBox(
                  hint: "XYZ Pvt. Ltd",
                  asset: "assets/others/cil_industry.png",
                  ctrl: controller.companyCtrl,
                ),

                const SizedBox(height: 18),

                _label("Industry"),
                _inputBox(
                  hint: "IT / Marketing / Sales / Finance / Other",
                  asset: "assets/others/tdesign_city.png",
                  ctrl: controller.industryCtrl,
                ),

                const SizedBox(height: 18),

                _label("Experience Level"),
                _inputBox(
                  hint: "Fresher / 1–3 / 3–5 / 5+ years",
                  asset: "assets/others/carbon.png",
                  ctrl: controller.experienceCtrl,
                ),

                const SizedBox(height: 18),

                _label("Bio"),
                _bioBox(
                  hint: "Tell us about yourself...",
                  asset: "assets/others/pencil.png",
                  ctrl: controller.bioCtrl,
                ),

                const SizedBox(height: 26),

                /// SAVE BUTTON
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.VERIFICATION_9),
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "Save & Continue",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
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
        height: 56,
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
