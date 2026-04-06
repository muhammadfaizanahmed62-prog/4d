import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:get/get.dart';

class OptionsCard extends GetView<CartPageController> {
  const OptionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xff141A3A), Color(0xff1B2250)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.6),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔥 HEADER
            Row(
              children: const [
                Icon(Icons.tune_rounded, color: Colors.white70),
                SizedBox(width: 6),
                Text(
                  "Customization Options",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔤 FONT FIELD (PREMIUM)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: const Color(0xff0B1026),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  cursorColor: Colors.white,
                  decoration: const InputDecoration(
                    icon: Icon(Icons.font_download, color: Colors.white70),
                    hintText: "Enter Font Name",
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                  onChanged: (v) => controller.font.value = v,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔽 PLACEMENT (TABAAHI BUTTON STYLE)
            const Text(
              "Placement",
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 10),

            Row(
              children: ["Front", "Back"].map((e) {
                final isSelected = controller.placement.value == e;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.placement.value = e,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xff4A5BFF),
                                  Color(0xff7A8BFF),
                                ],
                              )
                            : null,
                        color: isSelected
                            ? null
                            : Colors.white.withOpacity(0.05),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : Colors.white24,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: const Color(0xff4A5BFF)
                                      .withOpacity(0.5),
                                  blurRadius: 12,
                                ),
                              ]
                            : [],
                      ),
                      child: Center(
                        child: Text(
                          e,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.white60,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            /// 🔘 FULL PRINT SWITCH (TABAAHI)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white.withOpacity(0.05),
                border: Border.all(color: Colors.white24),
              ),
              child: Row(
                children: [
                  const Icon(Icons.print, color: Colors.white70),

                  const SizedBox(width: 10),

                  const Expanded(
                    child: Text(
                      "Full Shirt Print",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  Switch(
                    value: controller.fullPrint.value,
                    onChanged: (v) {
                      controller.fullPrint.value = v;
                    },
                    activeColor: const Color(0xff4A5BFF),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}