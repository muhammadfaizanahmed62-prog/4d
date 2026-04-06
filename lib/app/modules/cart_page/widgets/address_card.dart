import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class AddressCard extends GetView<CartPageController> {
  const AddressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isEmpty = controller.address.value.trim().isEmpty;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,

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
                Icon(Icons.location_on_rounded, color: Colors.white70),
                SizedBox(width: 6),
                Text(
                  "Delivery Address",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// 📍 ADDRESS TEXT
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                isEmpty
                    ? "No address added yet.\nPlease add your delivery address."
                    : controller.address.value,
                key: ValueKey(isEmpty),
                style: TextStyle(
                  color: isEmpty ? Colors.white54 : Colors.white,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔥 BUTTON (TABAAHI)
            GestureDetector(
              onTap: () async {
                await Get.toNamed(Routes.ADDRESS_PAGE);

                /// 🔥 REFRESH AFTER RETURN
                controller.fetchAddress();
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),

                  /// 🔥 GRADIENT BUTTON
                  gradient: LinearGradient(
                    colors: isEmpty
                        ? [Color(0xff4A5BFF), Color(0xff7A8BFF)]
                        : [Color(0xff00C853), Color(0xff64DD17)],
                  ),

                  /// 🔥 GLOW EFFECT
                  boxShadow: [
                    BoxShadow(
                      color: (isEmpty
                              ? const Color(0xff4A5BFF)
                              : const Color(0xff00C853))
                          .withOpacity(0.5),
                      blurRadius: 18,
                      spreadRadius: 1,
                    ),
                  ],
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isEmpty ? Icons.add_location_alt : Icons.edit_location_alt,
                      color: Colors.white,
                      size: 20,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      isEmpty ? "Add Address" : "Edit Address",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}