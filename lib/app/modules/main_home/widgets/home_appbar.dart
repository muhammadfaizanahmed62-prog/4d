import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:get/get.dart';

class HomeAppBar extends GetView<MainHomeController>
    implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(70.h);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// LEFT ICON
            GestureDetector(
              onTap: controller.openDrawer,
              child: Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.08),
                ),
                child: Icon(Icons.menu, color: Colors.white, size: 20.sp),
              ),
            ),

            /// TITLE
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Obx(
                  () => Text(
                    controller.userName.value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            /// RIGHT SIDE
            Row(
              children: [
                /// 🔔 NOTIFICATION
                Stack(
                  children: [
                    GestureDetector(
                      onTap: controller.onNotificationTap,
                      child: Container(
                        width: 42.w,
                        height: 42.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(.08),
                        ),
                        child: Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                    ),

                    /// 🔥 BADGE (ONLY SHOW IF > 0)
                    Positioned(
                      right: 2,
                      top: 2,
                      child: Obx(() {
                        if (controller.notificationCount.value == 0) {
                          return const SizedBox(); // ❌ hide badge
                        }

                        return Container(
                          padding: EdgeInsets.all(4.w),
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            controller.notificationCount.value.toString(),
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),

                SizedBox(width: 12.w),

                /// 👤 PROFILE
                GestureDetector(
                  onTap: controller.onProfileTap,
                  child: Obx(() {
                    if (controller.hasUserImage) {
                      return CircleAvatar(
                        radius: 20.r,
                        backgroundImage: FileImage(
                          File(controller.userImage.value),
                        ),
                      );
                    } else if (controller.googlePhotoUrl.value.isNotEmpty) {
                      return CircleAvatar(
                        radius: 20.r,
                        backgroundImage: NetworkImage(
                          controller.googlePhotoUrl.value,
                        ),
                      );
                    } else {
                      return CircleAvatar(
                        radius: 20.r,
                        backgroundColor: Colors.white.withOpacity(.1),
                        child: Image.asset(
                          "assets/images/avatar.png",
                          width: 35.w,
                        ),
                      );
                    }
                  }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
