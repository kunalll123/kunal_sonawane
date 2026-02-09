import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/sports/controller/sports_controller.dart';
import 'package:playymate/app/modules/sports/widgets/curved_scroll_navbar.dart';
import 'package:playymate/app/modules/sports/widgets/playmate_wheel.dart';

class SportsScreen extends StatelessWidget {
  SportsScreen({super.key});

  final controller = Get.put(SportsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Select Sports"),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          /// GRID OF SPORTS (NO Obx here)
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.sportsList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 3.5,
              ),
              itemBuilder: (_, index) {
                final sport = controller.sportsList[index];

                /// ✅ Obx ONLY around reactive part
                return Obx(() {
                  final selected = controller.selectedSports.contains(sport);

                  return GestureDetector(
                    onTap: () => controller.toggleSport(sport),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? Colors.blue
                              : Colors.blue.withOpacity(0.4),
                          width: 2,
                        ),
                        gradient: selected
                            ? const LinearGradient(
                                colors: [Colors.blue, Colors.cyan],
                              )
                            : null,
                      ),
                      child: Text(
                        sport,
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.white70,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),

          /// CONTINUE BUTTON (this Obx is correct)
          /// bottom curved selector
          // CurvedScrollNavbar(),
          PlaymateHighFidelityWheel(),

          /// continue button
          // Obx(
          //   () => Padding(
          //     padding: const EdgeInsets.all(16),
          //     child: ElevatedButton(
          //       style: ElevatedButton.styleFrom(
          //         minimumSize: const Size.fromHeight(50),
          //       ),
          //       onPressed: controller.selectedSports.isEmpty
          //           ? null
          //           : () {
          //               print(controller.selectedSports);
          //             },
          //       child: Text("Continue (${controller.selectedSports.length}/3)"),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
