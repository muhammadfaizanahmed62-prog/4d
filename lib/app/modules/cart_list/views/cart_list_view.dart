import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/cart_list/controllers/cart_list_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class CartListView extends GetView<CartListController> {
  const CartListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),

      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const Center(
            child: Text(
              "Your cart is empty",
              style: TextStyle(color: Colors.white54),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.cartItems.length,
          itemBuilder: (context, index) {
            final item = controller.cartItems[index];

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                /// 🔥 GRADIENT CARD
                gradient: const LinearGradient(
                  colors: [Color(0xff141A3A), Color(0xff1B2250)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                /// 🔥 SHADOW
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔥 LEFT IMAGES
                  Column(
                    children: [
                      /// PRODUCT IMAGE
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

                      const SizedBox(height: 8),

                      /// 🔥 DESIGN SNAPSHOT
                      if (item["designImage"] != null &&
                          item["designImage"].toString().isNotEmpty)
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.6),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: buildImage(
                              item["designImage"],
                              width: 90,
                              height: 90,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 14),

                  /// 🔥 RIGHT CONTENT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// TITLE
                        Text(
                          item["name"],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 6),

                        /// PRICE BADGE
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.green.withOpacity(0.15),
                          ),
                          child: Text(
                            "£${item["price"]}",
                            style: const TextStyle(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// 🔥 QTY CONTROLS (PREMIUM)
                        Row(
                          children: [
                            _qtyButton(Icons.remove, () {
                              controller.updateQuantity(
                                item["id"],
                                item["quantity"] - 1,
                              );
                            }),

                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white.withOpacity(0.08),
                              ),
                              child: Text(
                                item["quantity"].toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            _qtyButton(Icons.add, () {
                              controller.updateQuantity(
                                item["id"],
                                item["quantity"] + 1,
                              );
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// 🔥 ARROW BUTTON (GLOW)
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.CART_PAGE, arguments: item);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff4A5BFF).withOpacity(0.5),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  /// 🔥 PREMIUM QTY BUTTON
  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),

          gradient: const LinearGradient(
            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
          ),

          boxShadow: [
            BoxShadow(
              color: const Color(0xff4A5BFF).withOpacity(0.5),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }

  /// 🔥 IMAGE BUILDER (SAFE)
  Widget buildImage(String path,
      {double width = 80, double height = 80}) {
    if (path.startsWith("http")) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    } else if (path.startsWith("assets")) {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    } else {
      return Icon(Icons.image, color: Colors.white, size: width);
    }
  }
}