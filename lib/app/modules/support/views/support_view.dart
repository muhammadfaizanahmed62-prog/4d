import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/support_controller.dart';

class SupportView extends GetView<SupportController> {
  const SupportView({super.key});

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
          "Support",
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
          /// 🔥 QUICK ACTIONS
          _sectionTitle("Contact Us", isDark),

          SizedBox(height: 12.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _actionCard(Icons.call, "Call", controller.callSupport, isDark),
              _actionCard(Icons.chat, "WhatsApp", controller.openWhatsApp, isDark),
              _actionCard(Icons.email, "Email", controller.sendEmail, isDark),
            ],
          ),

          SizedBox(height: 30.h),

          /// 🔥 FAQ
          _sectionTitle("FAQs", isDark),

          SizedBox(height: 10.h),

          Obx(() => Column(
                children: List.generate(controller.faqs.length, (index) {
                  final item = controller.faqs[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xff141A3A) : Colors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        if (!isDark)
                          BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(
                            item["q"],
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          trailing: Icon(
                            controller.expandedIndex.value == index
                                ? Icons.remove
                                : Icons.add,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                          onTap: () => controller.toggleFAQ(index),
                        ),

                        if (controller.expandedIndex.value == index)
                          Padding(
                            padding: EdgeInsets.all(12.w),
                            child: Text(
                              item["a"],
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : Colors.black54,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              )),
        ],
      ),
    );
  }

  /// SECTION TITLE
  Widget _sectionTitle(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white : Colors.black,
      ),
    );
  }

  /// ACTION CARD
  Widget _actionCard(
      IconData icon, String title, VoidCallback onTap, bool isDark) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.w,
        padding: EdgeInsets.symmetric(vertical: 16.h),

        decoration: BoxDecoration(
          color: isDark ? const Color(0xff141A3A) : Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            if (!isDark) BoxShadow(color: Colors.black12, blurRadius: 4),
          ],
        ),

        child: Column(
          children: [
            Icon(icon, size: 28.sp, color: const Color(0xff4A5BFF)),
            SizedBox(height: 8.h),
            Text(
              title,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}