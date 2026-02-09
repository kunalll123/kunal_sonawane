import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/sports_controller.dart';

class CurvedScrollNavbar extends StatelessWidget {
  CurvedScrollNavbar({super.key});

  final controller = Get.find<SportsController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          /// glow background
          Container(
            height: 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              gradient: const RadialGradient(
                colors: [Color(0xFF00D4FF), Colors.transparent],
                radius: 1.2,
              ),
            ),
          ),

          /// scroll tabs — NO Obx here
          ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: controller.bottomTabs.length,
            itemBuilder: (_, i) {
              /// ✅ Obx ONLY where Rx is used
              return Obx(() {
                final selected = controller.bottomIndex.value == i;

                return GestureDetector(
                  onTap: () => controller.selectBottom(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 18,
                    ),
                    transform: Matrix4.identity()
                      ..scale(selected ? 1.15 : 0.95),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: selected
                          ? const LinearGradient(
                              colors: [Color(0xFF3DDCFF), Color(0xFF2A7BFF)],
                            )
                          : const LinearGradient(
                              colors: [Color(0xFF1B1B1B), Color(0xFF000000)],
                            ),
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                color: Colors.cyan.withOpacity(.6),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ]
                          : [],
                      border: Border.all(
                        color: Colors.cyan.withOpacity(.5),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      controller.bottomTabs[i],
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.white70,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                );
              });
            },
          ),
        ],
      ),
    );
  }
}
