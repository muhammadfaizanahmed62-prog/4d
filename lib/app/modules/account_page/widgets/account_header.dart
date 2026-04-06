import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/account_page/controllers/account_page_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class AccountHeader extends GetView<AccountPageController> {
  const AccountHeader({super.key});

  Future<void> openGoogleAccount() async {
    final Uri url = Uri.parse("https://myaccount.google.com/personal-info");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch Google account settings");
    }
  }

  @override
Widget build(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final textColor = isDark ? Colors.white : Colors.black;
  final subTextColor = isDark ? Colors.white54 : Colors.black54;

  return Obx(() {
    if (!controller.isLoggedIn.value) {
      return Column(
        children: [
          CircleAvatar(
            radius: 35.r,
            backgroundColor: isDark ? Colors.white10 : Colors.black12,
            child: Icon(Icons.person, color: textColor, size: 30.sp),
          ),

          SizedBox(height: 12.h),

          Text(
            "You are not logged in",
            style: TextStyle(
              color: textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            "Login to manage your account",
            style: TextStyle(color: subTextColor, fontSize: 12.sp),
          ),

          SizedBox(height: 12.h),

          ElevatedButton(
            onPressed: () {
              Get.toNamed(Routes.LOGIN_SCREEN);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff4A5BFF),
            ),
            child: const Text("Login", style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    }

    final isGoogleUser = controller.provider.value == "google";

    final image = controller.userImage.value.isNotEmpty
        ? FileImage(File(controller.userImage.value))
        : controller.googlePhotoUrl.value.isNotEmpty
        ? NetworkImage(controller.googlePhotoUrl.value)
        : null;

    return Row(
      children: [
        Stack(
          children: [
            GestureDetector(
              onTap: () {
                if (isGoogleUser) {
                  openGoogleAccount();
                  return;
                }

                if (controller.userImage.value.isEmpty) return;

                Get.dialog(
                  Dialog(
                    backgroundColor: Colors.transparent,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: Image.file(
                        File(controller.userImage.value),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
              child: CircleAvatar(
                radius: 35.r,
                backgroundColor: isDark ? Colors.white10 : Colors.black12,
                backgroundImage: image as ImageProvider?,
                child: image == null
                    ? Icon(Icons.person, color: textColor, size: 30.sp)
                    : null,
              ),
            ),

            if (!isGoogleUser)
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: controller.pickImage,
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: const BoxDecoration(
                      color: Color(0xff4A5BFF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      size: 16.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),

        SizedBox(width: 15.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.userName.value,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 4.h),

              Text(
                controller.userEmail.value,
                style: TextStyle(color: subTextColor, fontSize: 13.sp),
              ),

              if (isGoogleUser)
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    "Managed by Google",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
            ],
          ),
        ),

        if (!isGoogleUser)
          IconButton(
            onPressed: controller.openEditProfile,
            icon: Icon(Icons.edit, color: textColor),
          ),
      ],
    );
  });
}
}
