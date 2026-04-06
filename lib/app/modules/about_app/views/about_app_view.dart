import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/about_app_controller.dart';

class AboutAppView extends GetView<AboutAppController> {
  const AboutAppView({super.key});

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
          "About App",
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

      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          /// 🔥 APP LOGO / NAME
          Column(
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),
                child: Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 40.sp,
                ),
              ),

              SizedBox(height: 12.h),

              Text(
                controller.appName,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              SizedBox(height: 6.h),

              Text(
                "Design Your Style",
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
            ],
          ),

          SizedBox(height: 30.h),

          /// 🔥 DESCRIPTION
          _card(
            child: Text(
              "4Dimensions is a modern customization platform where you can design your own shirts, hoodies, mugs and more. Turn your creativity into reality with ease and style.",
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 14.sp,
              ),
            ),
            isDark: isDark,
          ),

          SizedBox(height: 20.h),

          /// 🔥 FEATURES
          _card(
            isDark: isDark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _feature("🎨 Custom Designs"),
                _feature("⚡ Fast & Easy Ordering"),
                _feature("🚚 Reliable Delivery"),
                _feature("💎 Premium Quality"),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          /// 🔥 VERSION
          _card(
            isDark: isDark,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "App Version",
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                Text(
                  controller.version,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 40.h),

          /// 🔥 FOOTER
          Center(
            child: Text(
              "Made with ❤️ by 4Dimensions",
              style: TextStyle(
                color: isDark ? Colors.white38 : Colors.black38,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// CARD UI
  Widget _card({required Widget child, required bool isDark}) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff141A3A) : Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          if (!isDark) BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: child,
    );
  }

  /// FEATURE ITEM
  Widget _feature(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}