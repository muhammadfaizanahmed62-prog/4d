import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart';
import 'package:get/get.dart';
import '../controllers/wishlist_controller.dart';

class WishlistView extends GetView<WishlistController> {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Wishlist",
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Get.back(),
        ),
      ),

      body: Obx(() {
        /// EMPTY STATE
        if (controller.wishlist.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 80,
                  color: isDark ? Colors.white30 : Colors.black26,
                ),
                SizedBox(height: 20.h),
                Text(
                  "Your wishlist is empty",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Save items you like to see them here",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? Colors.white54 : Colors.black54,
                  ),
                ),
              ],
            ),
          );
        }

        /// LIST VIEW
        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: controller.wishlist.length,
          itemBuilder: (context, index) {
            final item = controller.wishlist[index];

            return GestureDetector(
              onTap: () async {
                int tabIndex = 1;

                if (item["type"] == "tshirt") {
                  tabIndex = 1;
                } else if (item["type"] == "hoodie") {
                  tabIndex = 2;
                } else {
                  tabIndex = 3;
                }

                final mainController = Get.find<MainHomeController>();

                /// 🔥 STEP 1: GO TO HOME (BOTTOM NAV)
                mainController.changeTab(0);

                /// 🔥 STEP 2: CLOSE WISHLIST SCREEN
                Get.back();

                /// 🔥 STEP 3: OPEN CORRECT TAB
                Future.delayed(const Duration(milliseconds: 100), () {
                  Get.find<NavHomeMainController>().changeTab(tabIndex);
                });
              },

              child: Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(12.w),

                decoration: BoxDecoration(
                  color: isDark ? const Color(0xff141A3A) : Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),

                child: Row(
                  children: [
                    /// 🖼 IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.network(
                        item["image"] ?? "",
                        width: 70.w,
                        height: 70.w,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 70.w,
                          height: 70.w,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    SizedBox(width: 12.w),

                    /// TEXT
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["name"] ?? "",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(
                            "£${item["price"] ?? 0}",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// ❤️ REMOVE BUTTON
                    GestureDetector(
                      onTap: () {
                        controller.removeItem(item["name"]);
                      },
                      child: const Icon(Icons.favorite, color: Colors.red),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
