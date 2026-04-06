import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/services/wishlist_animation.dart';
import 'package:get/get.dart';
import '../controllers/nav_home_main_controller.dart';

class HomeTopPicks extends GetView<NavHomeMainController> {
  const HomeTopPicks({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔥 TITLE
        Text(
          "Top Picks For You",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),

        SizedBox(height: 12.h),

        /// 🔥 HORIZONTAL SCROLL
        SizedBox(
          height: 260.h,
          child: Obx(
            () => ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.topPicks.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                final item = controller.topPicks[index];
                return _card(context,item);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _card(BuildContext context,Map<String, dynamic> item) {
    return Obx(() {
      final isFav = controller.wishlist.any((e) => e["name"] == item["name"]);

      return Container(
        width: 170.w,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r)),
        child: Stack(
          children: [
            /// 🔥 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: item["image"] == ""
                  ? Container(
                      color: Colors.black,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : CachedNetworkImage(
                      imageUrl: item["image"],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
            ),

            /// 🔥 OVERLAY
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            /// 🔥 TAG (Best Seller / New)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: item["tag"] == "Best Seller"
                      ? Colors.orange
                      : Colors.blue,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  item["tag"],
                  style: TextStyle(fontSize: 10.sp, color: Colors.white),
                ),
              ),
            ),

            /// ❤️ WISHLIST
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  final mainController2 = Get.find<NavHomeMainController>();

                  final exists = mainController2.wishlist.any(
                    (e) => e["name"] == item["name"],
                  );

                  /// 🔥 VIBRATION
                  HapticFeedback.mediumImpact();

                  /// 🔥 TOGGLE
                  mainController2.toggleWishlist(item);

                  /// 🔥 ANIMATION
                  WishlistAnimation.show(
                    context, // quick fix yahan chalega
                    isAdded: !exists,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.white,
                    size: 18.sp,
                  ),
                ),
              ),
            ),

            /// 🔥 CONTENT
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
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

                  SizedBox(height: 2.h),

                  Text(
                    "£${item["price"]}",
                    style: TextStyle(color: Colors.white70, fontSize: 11.sp),
                  ),

                  SizedBox(height: 8.h),

                  /// 🔥 BUTTON
                  GestureDetector(
      onTap: () async {
  final mainController = Get.find<MainHomeController>();
  final customizerController = Get.find<CustomizerPageController>();

  /// 🔥 PASS FULL PRODUCT DATA
  customizerController.setProductData({
    "name": item["name"],
    "price": item["price"],
    "image": item["image"],
    "type": item["type"],
    "designImage": item["designImage"],
  });

  customizerController.setShirt(item["designImage"]);

  await mainController.changeTab(3);
},
                    child: Container(
                      height: 36.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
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
