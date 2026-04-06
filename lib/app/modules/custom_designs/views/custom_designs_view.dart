import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/custom_designs_controller.dart';

class CustomDesignsView extends GetView<CustomDesignsController> {
  const CustomDesignsView({super.key});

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
          "My Custom Designs",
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
        if (controller.designs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.design_services_outlined,
                  size: 80,
                  color: isDark ? Colors.white30 : Colors.black26,
                ),

                SizedBox(height: 20.h),

                Text(
                  "Nothing to show",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),

                SizedBox(height: 8.h),

                Text(
                  "Please start designing",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? Colors.white54 : Colors.black54,
                  ),
                ),
              ],
            ),
          );
        }

        /// LIST VIEW (future use)
        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: controller.designs.length,
          itemBuilder: (context, index) {
            final item = controller.designs[index];

            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xff141A3A) : Colors.white,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: [
                  if (!isDark) BoxShadow(color: Colors.black12, blurRadius: 6),
                ],
              ),
              child: Text(
                item["title"],
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 14.sp,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
