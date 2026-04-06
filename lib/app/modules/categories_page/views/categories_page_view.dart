import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/wrap_refresh_indicator.dart';
import 'package:get/get.dart';
import '../controllers/categories_page_controller.dart';

class CategoriesPageView extends GetView<CategoriesPageController> {
  const CategoriesPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,

      child: WarpIndicator(
        onRefresh: controller.refreshHome,

        skyColor: Theme.of(context).scaffoldBackgroundColor,
        starsCount: 40,

        starColorGetter: (index) {
          return index % 2 == 0
              ? const Color(0xff4A5BFF)
              : const Color(0xff7A8BFF);
        },

        child: Obx(() {
          return ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              SizedBox(height: 10.h),

              Text(
                "Categories",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              SizedBox(height: 20.h),

              /// 🔥 FULL WIDTH CARDS
              ...controller.categories.map((cat) {
                return _categoryCard(cat);
              }).toList(),

              SizedBox(height: 30.h),
            ],
          );
        }),
      ),
    );
  }

  /// 🔥 CATEGORY CARD
  Widget _categoryCard(Map<String, dynamic> cat) {
    return GestureDetector(
      onTap: () {
        int tabIndex = 1;

        if (cat["type"] == "tshirt") {
          tabIndex = 1;
        } else if (cat["type"] == "hoodie") {
          tabIndex = 2;
        } else {
          tabIndex = 3;
        }

       final mainController = Get.find<MainHomeController>();

/// 🔥 SWITCH TAB
mainController.changeTab(0);

/// 🔥 OPTIONAL: agar tumhari home screen me inner tabs hain
Future.delayed(const Duration(milliseconds: 100), () {
  Get.find<NavHomeMainController>().changeTab(tabIndex);
});
      },
      child: Container(
        height: 170.h,
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Stack(
            children: [
              Positioned.fill(
                child: CachedNetworkImage(
                  imageUrl: cat["image"],
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (_, __, ___) =>
                      const Icon(Icons.error, color: Colors.white),
                ),
              ),

              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.85),
                        Colors.black.withOpacity(0.3),
                        Colors.transparent,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),

              Positioned(
                left: 16.w,
                top: 0,
                bottom: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      cat["title"],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                        gradient: const LinearGradient(
                          colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                        ),
                      ),
                      child: Text(
                        "Go Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
