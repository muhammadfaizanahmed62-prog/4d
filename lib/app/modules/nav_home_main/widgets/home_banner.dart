import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/nav_home_main_controller.dart';

class HomeBanner extends GetView<NavHomeMainController> {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final imageUrl = controller.bannerImage.value;

      return Container(
        height: 200.h,
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(22.r)),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(22.r),
          child: Stack(
            children: [
              /// 🔥 IMAGE / LOADING
              imageUrl.isEmpty
                  ? Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.grey.shade800, Colors.grey.shade900],
                        ),
                      ),
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  : CachedNetworkImage(
                      imageUrl: imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,

                      /// ⚡ LOADING (instant feel)
                      placeholder: (context, url) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.grey.shade800,
                              Colors.grey.shade900,
                            ],
                          ),
                        ),
                        child: const Center(child: CircularProgressIndicator()),
                      ),

                      /// ❌ ERROR FALLBACK
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error, color: Colors.white),
                    ),

              /// 🔥 GRADIENT OVERLAY (premium)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.75),
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
              ),

              /// 🔥 CONTENT
              Padding(
                padding: EdgeInsets.all(18.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    /// TITLE
                    Text(
                      "Customize Your Style",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    SizedBox(height: 6.h),

                    /// SUBTITLE
                    Text(
                      "Design Your Own T-Shirts & Hoodies",
                      style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                    ),

                    SizedBox(height: 12.h),

                    /// 🔥 BUTTON (premium gradient + shadow)
                    GestureDetector(
                      onTap: () {
                        // TODO: navigate to customizer
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          gradient: const LinearGradient(
                            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xff4A5BFF).withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          "Get Started",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
