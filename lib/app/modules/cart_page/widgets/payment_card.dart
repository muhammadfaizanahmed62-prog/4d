import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/common_card.dart';
import 'package:get/get.dart';

class PaymentCard extends GetView<CartPageController> {
  const PaymentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isCOD = controller.paymentMethod.value == "cod";

      return card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Payment Method",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            /// 💵 CASH ON DELIVERY
            GestureDetector(
              onTap: () {
                if (isCOD) {
                  controller.paymentMethod.value = "";
                } else {
                  controller.paymentMethod.value = "cod";
                }
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCOD ? Colors.green : Colors.white24,
                    width: 1.5,
                  ),
                  color: isCOD
                      ? Colors.green.withOpacity(0.15)
                      : Colors.transparent,
                ),
                child: Row(
                  children: [
                    Icon(
                      isCOD
                          ? Icons.check_circle
                          : Icons.radio_button_off,
                      color: isCOD ? Colors.green : Colors.white54,
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: Text("Cash on Delivery"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            /// 💳 ONLINE PAYMENT (DISABLED)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
                color: Colors.white.withOpacity(0.03),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock, color: Colors.white38),

                  const SizedBox(width: 10),

                  const Expanded(
                    child: Text(
                      "Online Payments (Coming Soon)",
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Secure online payments with Visa & MasterCard will be available soon.",
              style: TextStyle(
                color: Colors.white38,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
        ),
      );
    });
  }
}