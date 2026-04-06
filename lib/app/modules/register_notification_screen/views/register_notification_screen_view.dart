import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_notification_screen/widgets/notification_feature_item.dart';
import 'package:fourd_app/app/modules/register_notification_screen/widgets/notification_primary_button.dart';
import 'package:fourd_app/app/modules/register_notification_screen/widgets/notification_secondary_button.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';

import 'package:get/get.dart';

import '../controllers/register_notification_screen_controller.dart';

class RegisterNotificationScreenView
    extends GetView<RegisterNotificationScreenController> {
  RegisterNotificationScreenView({super.key});
  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),

                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),

                  child: Column(
                    children: [
                      SizedBox(height: 10.h),

                      //BACK
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: regController.previousStep,
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(.06),
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                              size: 18.sp,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 40.h),

                      /// ICON
                      Container(
                        width: 90.w,
                        height: 90.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xffF6E2B3),
                        ),
                        child: Icon(
                          Icons.notifications,
                          size: 40.sp,
                          color: Colors.orange,
                        ),
                      ),

                      SizedBox(height: 30.h),

                      /// TITLE
                      Text(
                        "Real-time alerts for your orders",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      /// SUBTITLE
                      Text(
                        "Stay updated about your custom clothing orders and delivery status instantly.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 14.sp,
                        ),
                      ),

                      SizedBox(height: 40.h),

                      /// FEATURES
                      const NotificationFeatureItem(
                        icon: Icons.flash_on,
                        title: "Instant order status updates",
                      ),

                      const NotificationFeatureItem(
                        icon: Icons.security,
                        title: "Secure payment confirmations",
                      ),

                      const NotificationFeatureItem(
                        icon: Icons.local_shipping,
                        title: "Delivery tracking alerts",
                      ),

                      const NotificationFeatureItem(
                        icon: Icons.insights,
                        title: "Personalised product suggestions",
                      ),

                      SizedBox(height: 40.h),

                      /// ENABLE BUTTON
                      notificationPrimaryButton(
                        text: "Enable Push Notifications",
                        onTap: controller.enableNotifications,
                      ),

                      SizedBox(height: 14.h),

                      /// SKIP
                      notificationSecondaryButton(
                        text: "Not Now",
                        onTap: controller.skip,
                      ),

                      SizedBox(height: 30.h),

                      Text(
                        "You can change notification settings anytime in your profile.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 11.sp,
                        ),
                      ),

                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
