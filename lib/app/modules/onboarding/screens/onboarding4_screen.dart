import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:playymate/app/modules/onboarding/controller/onboarding4_controller.dart';

class Onboarding4Screen extends GetView<Onboarding4Controller> {
  const Onboarding4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Obx(() {
          final pageIndex = controller.pageIndex.value;
          final pages = controller.pages;
          final isLast = pageIndex == pages.length - 1;

          return Column(
            children: [
              /// IMAGE SLIDER — unchanged
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: pages.length,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (_, i) {
                    final p = pages[i];
                    final color = p.borderColor ?? Colors.pinkAccent;

                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: color, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: color.withOpacity(.35),
                              blurRadius: 30,
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          p.image,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// TEXT AREA — same layout
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: pages[pageIndex].whiteTitle,
                            style: const TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: pages[pageIndex].redTitle,
                            style: const TextStyle(color: Color(0xFFFF4D00)),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      pages[pageIndex].subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey, fontSize: 15),
                    ),

                    const SizedBox(height: 18),

                    /// DOTS — unchanged
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        pages.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: pageIndex == i ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: pageIndex == i
                                ? Colors.pinkAccent
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    /// NEXT BUTTON — same position & style
                    if (!isLast)
                      Padding(
                        padding: const EdgeInsets.only(top: 30, left: 220),
                        child: Obx(
                          () => Container(
                            height: 44,
                            width: 81,
                            decoration: BoxDecoration(
                              color: controller.isNextActive.value
                                  ? const Color.fromARGB(255, 203, 73, 188)
                                  : const Color.fromRGBO(44, 16, 41, 1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: TextButton(
                              onPressed: controller.nextPage,
                              child: const Text(
                                "Next",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      /// GET STARTED — unchanged
                      GestureDetector(
                        onTap: controller.goLast,
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF00CC), Color(0xFFFF8800)],
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: const Center(
                            child: Text(
                              "Get Started",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
