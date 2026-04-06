import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart'; // ✅ ADD THIS
import 'package:fourd_app/app/services/wishlist_animation.dart';
import 'package:get/get.dart';
import '../controllers/shirts_controller.dart';

class ShirtsView extends GetView<ShirtsController> {
  const ShirtsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      return ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          Text(
            "T-Shirts",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),

          SizedBox(height: 16.h),

          /// 🔥 GRID
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.shirts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14.h,
              crossAxisSpacing: 12.w,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              final item = controller.shirts[index];
              return _shirtCard(context, item);
            },
          ),
        ],
      );
    });
  }

  Widget _shirtCard(BuildContext context, Map<String, dynamic> item) {
    return Obx(() {
      final mainController2 = Get.find<NavHomeMainController>(); // ✅ GLOBAL

      /// ❤️ FIXED WISHLIST CHECK
      final isFav = mainController2.wishlist.any(
        (e) => e["name"] == item["name"],
      );

      /// 🔥 SELECTED BORDER
      final homeController = Get.find<MainHomeController>();
      final isSelected =
          homeController.selectedProductName.value == item["name"];

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          border: isSelected ? Border.all(color: Colors.blue, width: 2) : null,
        ),
        child: Stack(
          children: [
            /// 🔥 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(18.r),
              child: CachedNetworkImage(
                imageUrl: item["image"],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                placeholder: (_, __) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (_, __, ___) =>
                    const Icon(Icons.error, color: Colors.white),
              ),
            ),

            /// 🔥 OVERLAY
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            /// 🔥 TAG
            if (item["tag"] != "")
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: item["tag"] == "Best Seller"
                        ? Colors.orange
                        : Colors.blue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item["tag"],
                    style: TextStyle(color: Colors.white, fontSize: 10.sp),
                  ),
                ),
              ),

            /// ❤️ GLOBAL WISHLIST BUTTON (FIXED)
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {

                  final exists = mainController2.wishlist.any(
                    (e) => e["name"] == item["name"],
                  );

                  /// 🔥 VIBRATION
                  HapticFeedback.mediumImpact();

                  /// 🔥 TOGGLE (GLOBAL WISHLIST)
                  mainController2.toggleWishlist({
                    "name": item["name"],
                    "price": item["price"],
                    "image": item["image"],
                    "type": "tshirt", // ✅ IMPORTANT
                  });

                  /// 🔥 SELECTED PRODUCT (BORDER SHOW)
                  mainController2.selectedProductName.value = item["name"];

                  /// 🔥 ANIMATION
                  WishlistAnimation.show(context, isAdded: !exists);
                },
                child: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.white,
                ),
              ),
            ),

            /// 🔥 CONTENT
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["name"],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    "£${item["price"]}",
                    style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                  ),

                  SizedBox(height: 8.h),

                  /// 🔥 BUTTON
                  GestureDetector(
                    onTap: () async {
                      final mainController = Get.find<MainHomeController>();
                      final customizerController =
                          Get.find<CustomizerPageController>();

                      customizerController.setShirt(item["designImage"]);
                      await mainController.changeTab(3);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Customize Now",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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
}
