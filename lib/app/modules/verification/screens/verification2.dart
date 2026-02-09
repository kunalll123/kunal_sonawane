import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/verification/controller/age_verification_controller.dart';

class AgeVerificationScreen extends GetView<AgeVerificationController> {
  const AgeVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: Get.back,
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          /// TITLE (font swapped only)
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
              ),
              children: [
                TextSpan(
                  text: "How ",
                  style: TextStyle(color: Colors.white),
                ),
                TextSpan(
                  text: "Old ",
                  style: TextStyle(color: Color(0xFFFF4D00)),
                ),
                TextSpan(
                  text: "Are You",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Please Provide your age in Years",
            style: TextStyle(color: Colors.white54, fontSize: 13),
          ),

          const SizedBox(height: 20),

          /// WHEELS — SAME
          SizedBox(
            height: 311,
            child: Row(
              children: [
                Expanded(
                  child: _buildWheel(
                    controller.days,
                    controller.dayCtrl,
                    controller.setDay,
                    () => controller.day.value - 1,
                  ),
                ),

                Expanded(
                  child: _buildWheel(
                    controller.months,
                    controller.monthCtrl,
                    controller.setMonth,
                    () => controller.monthIndex.value,
                  ),
                ),

                Expanded(
                  child: _buildWheel(
                    controller.years,
                    controller.yearCtrl,
                    controller.setYear,
                    () => controller.years.indexOf(controller.year.value),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          /// INFO CARD — UI SAME
          Obx(
            () => Container(
              height: 244,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    colors: [
                      Color.fromRGBO(239, 58, 255, 1),
                      Color.fromRGBO(255, 131, 25, 1),
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(1.5),

                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    children: [
                      Text(
                        "You’re ${controller.age}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Is ${controller.months[controller.monthIndex.value]} "
                        "${controller.day.value}, "
                        "${controller.year.value} your birthday? This can only be changed once.",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 16),

                      GestureDetector(
                        onTap: controller.continueFlow,
                        child: Container(
                          height: 50,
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
                              "Continue",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Edit",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Wheel — unchanged visually
  Widget _buildWheel(
    List list,
    FixedExtentScrollController ctrl,
    Function(int) onSelected,
    int Function() selectedIndexGetter,
  ) {
    return CupertinoPicker(
      backgroundColor: Colors.black,
      itemExtent: 42,
      scrollController: ctrl,
      onSelectedItemChanged: onSelected,
      selectionOverlay: Container(),

      children: List.generate(list.length, (i) {
        return Obx(() {
          final isSelected = i == selectedIndexGetter();

          return Center(
            child: isSelected
                ? Text(
                    list[i].toString(),
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [
                            Color.fromRGBO(239, 58, 255, 1),
                            Color.fromRGBO(255, 131, 25, 1),
                          ],
                        ).createShader(const Rect.fromLTWH(0, 0, 140, 40)),
                    ),
                  )
                : Text(
                    list[i].toString(),
                    style: const TextStyle(fontSize: 16, color: Colors.white38),
                  ),
          );
        });
      }),
    );
  }
}
