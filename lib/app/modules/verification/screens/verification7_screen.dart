import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/verification7_controller.dart';

class PersonalVerification7Screen extends GetView<Verification7Controller> {
  const PersonalVerification7Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(color: Colors.white),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const SizedBox(height: 10),

              /// ===== TITLE (UNCHANGED UI) =====
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "What are you ",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 32,
                        color: Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: "doing ",
                      style: GoogleFonts.playfairDisplay(
                        color: const Color.fromRGBO(255, 77, 0, 1),
                        fontSize: 32,
                      ),
                    ),
                    WidgetSpan(
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
                        ).createShader(bounds),
                        child: Text(
                          "right now?",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              Text(
                "This helps us tailor your Playymate experience.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: const Color(0xFFA6A6A6),
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 22),

              /// ===== OPTIONS — OLD UI RESTORED =====
              Expanded(
                child: ListView.separated(
                  itemCount: controller.options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (_, i) {
                    final opt = controller.options[i];

                    return Obx(() {
                      final selected = controller.selectedIndex.value == i;

                      return GestureDetector(
                        onTap: () => controller.select(i), // ✅ logic unchanged
                        child: Container(
                          height: 62,
                          padding: const EdgeInsets.all(1.5),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                            gradient: LinearGradient(
                              colors: [
                                Color.fromRGBO(26, 67, 202, 1),
                                Color.fromRGBO(31, 204, 242, 1),
                              ],
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: selected
                                  ? const LinearGradient(
                                      colors: [
                                        Color.fromRGBO(26, 67, 202, 1),
                                        Color.fromRGBO(31, 204, 242, 1),
                                      ],
                                    )
                                  : const LinearGradient(
                                      colors: [
                                        Color(0xFF1A1A1A),
                                        Color(0xFF1A1A1A),
                                      ],
                                    ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.person,
                                  color: Colors.white,
                                  size: 20,
                                ),

                                const SizedBox(width: 14),

                                Expanded(
                                  child: Text(
                                    opt["title"]!,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),

                                _radio(selected),
                              ],
                            ),
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),

              const SizedBox(height: 12),

              /// ===== SAVE BUTTON (UNCHANGED LOGIC) =====
              GestureDetector(
                onTap: controller.save,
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

              GestureDetector(
                onTap: controller.skip,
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

              const SizedBox(height: 26),
            ],
          ),
        ),
      ),
    );
  }

  /// ===== RADIO UI — SAME AS OLD =====
  Widget _radio(bool selected) {
    return SizedBox(
      height: 22,
      width: 22,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 22,
            width: 22,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
          Container(
            height: 16,
            width: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: selected
                  ? const LinearGradient(
                      colors: [Color(0xFFEF3AFF), Color(0xFFFF8319)],
                    )
                  : null,
              border: selected
                  ? null
                  : Border.all(color: Colors.grey, width: 2),
            ),
          ),
        ],
      ),
    );
  }
}
