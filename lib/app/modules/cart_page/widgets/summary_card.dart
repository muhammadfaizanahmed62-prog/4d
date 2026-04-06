import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:get/get.dart';

class SummaryCard extends GetView<CartPageController> {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final productTotal =
          (controller.product["price"] ?? 0) *
          (controller.product["quantity"] ?? 1);

      final shipping = controller.shipping;
      final total = controller.subtotal;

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
                Icon(Icons.receipt_long, color: Colors.white70),
                SizedBox(width: 6),
                Text(
                  "Order Summary",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 💸 PRODUCT
            _row(
              title: "Product",
              value: productTotal,
              icon: Icons.shopping_bag_outlined,
            ),

            const SizedBox(height: 10),

            /// 🚚 SHIPPING
            _row(
              title: "Shipping",
              value: shipping,
              icon: Icons.local_shipping_outlined,
            ),

            const SizedBox(height: 14),

            /// 🔥 DIVIDER (GRADIENT)
            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.white.withOpacity(0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 💰 TOTAL (HIGHLIGHT)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff4A5BFF).withOpacity(0.5),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.payments, color: Colors.white),

                  const SizedBox(width: 10),

                  const Expanded(
                    child: Text(
                      "Total",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Text(
                    "£$total",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  /// 🔥 ROW DESIGN
  Widget _row({
    required String title,
    required dynamic value,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 18),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),
        ),

        Text(
          "£$value",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}