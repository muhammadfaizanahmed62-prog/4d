import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:get/get.dart';

class ProductCard extends GetView<CartPageController> {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final item = controller.product;

      if (item.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final price = (item["price"] ?? 0).toDouble();
      final qty = item["quantity"] ?? 1;
      final total = price * qty;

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
                Icon(Icons.shopping_bag_rounded, color: Colors.white70),
                SizedBox(width: 6),
                Text(
                  "Your Product",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔥 PRODUCT INFO ROW
            Row(
              children: [
                /// IMAGE (WITH GLOW)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: buildImage(item["image"]),
                  ),
                ),

                const SizedBox(width: 14),

                /// DETAILS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["name"] ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 6),

                      /// PRICE + QTY ROW
                      Row(
                        children: [
                          /// PRICE
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.green.withOpacity(0.15),
                            ),
                            child: Text(
                              "£$total",
                              style: const TextStyle(
                                color: Colors.greenAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),

                          /// QTY BADGE
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white.withOpacity(0.08),
                            ),
                            child: Text(
                              "Qty: $qty",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            /// 🔥 DESIGN PREVIEW (TABAAHI HERO)
            if (controller.editedImage.value.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Your Design Preview",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        controller.editedImage.value,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      );
    });
  }

  Widget buildImage(String? path) {
    if (path == null || path.isEmpty) {
      return const Icon(Icons.image, color: Colors.white, size: 70);
    }

    if (path.startsWith("http")) {
      return Image.network(path, width: 80, height: 80, fit: BoxFit.cover);
    } else if (path.startsWith("assets")) {
      return Image.asset(path, width: 80, height: 80, fit: BoxFit.cover);
    } else {
      return const Icon(Icons.image, color: Colors.white, size: 70);
    }
  }
}