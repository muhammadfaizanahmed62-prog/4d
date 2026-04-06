import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/services/wishlist_animation.dart';
import 'package:get/get.dart';
import '../controllers/nav_home_main_controller.dart';

class HomeCategories extends GetView<NavHomeMainController> {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔥 TITLE
        Text(
          "Popular Categories",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),

        SizedBox(height: 12.h),

        /// 🔥 HORIZONTAL CARDS
        Obx(
          () => SizedBox(
            height: 170.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.categories.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                final cat = controller.categories[index];

                return GestureDetector(
                  onTap: () {
                    /// 🔥 ROUTING
                    if (cat["type"] == "tshirt") {
                      controller.changeTab(1);
                    } else if (cat["type"] == "hoodie") {
                      controller.changeTab(2);
                    } else {
                      controller.changeTab(3);
                    }
                  },
                  child: _categoryCard(context,cat),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// 🔥 CARD DESIGN
  Widget _categoryCard(BuildContext context,Map<String, dynamic> cat) {
    return Obx(() {
      final isFav = controller.wishlist.any((e) => e["name"] == cat["title"]);

      return Container(
        width: 140.w,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18.r)),
        child: Stack(
          children: [
            /// 🔥 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(18.r),
              child: CachedNetworkImage(
                imageUrl: cat["image"] ?? "",
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,

                /// 🔥 LOADING (ONLY SPINNER)
                placeholder: (context, url) => Container(
                  color: Colors.black,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),

                /// 🔥 ERROR (NO ICON, CLEAN LOOK)
                errorWidget: (context, url, error) => Container(
                  color: Colors.black, // same bg
                ),
              ),
            ),

            /// 🔥 DARK OVERLAY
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

            /// 🔥 CONTENT
            Positioned(
              bottom: 10.h,
              left: 10.w,
              right: 10.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// TITLE
                  Text(
                    cat["title"],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  /// PRICE (£)
                  Text(
                    "£${cat["price"]}",
                    style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                  ),
                ],
              ),
            ),

            /// ❤️ WISHLIST BUTTON
            Positioned(
              top: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: () {
  final mainController2 = Get.find<NavHomeMainController>();

  final exists = mainController2.wishlist
      .any((e) => e["name"] == cat["title"]);

  /// 🔥 VIBRATION
  HapticFeedback.mediumImpact();

  /// 🔥 TOGGLE
  mainController2.toggleWishlist({
    "name": cat["title"],
    "price": cat["price"],
    "image": cat["image"],
    "type": cat["type"],
  });

  /// 🔥 ANIMATION
  WishlistAnimation.show(
    context,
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
          ],
        ),
      );
    });
  }
}
