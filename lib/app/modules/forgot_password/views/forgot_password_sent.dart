import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordSentView extends GetView<ForgotPasswordController> {
  const ForgotPasswordSentView({super.key});

  Future<void> openGmail() async {
    final Uri url = Uri.parse("https://mail.google.com");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch Google account settings");
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = Get.arguments;

    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.mark_email_read_outlined,
                size: 80.sp,
                color: const Color(0xff4A5BFF),
              ),

              SizedBox(height: 20.h),

              Text(
                "Check Your Email",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10.h),

              Text(
                "If an account exists for this",
                style: TextStyle(color: Colors.white54, fontSize: 13.sp),
              ),

              SizedBox(height: 5.h),

              Text(
                email,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "you will receive a password reset link.",
                style: TextStyle(color: Colors.white54, fontSize: 13.sp),
              ),

              SizedBox(height: 40.h),

              /// OPEN GMAIL BUTTON
              GestureDetector(
                onTap: openGmail,

                child: Container(
                  height: 55.h,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    gradient: const LinearGradient(
                      colors: [Color(0xff4A5BFF), Color(0xff6B4EFF)],
                    ),
                  ),

                  child: Center(
                    child: Text(
                      "Open Gmail",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              /// RESEND EMAIL
              Obx(() {
                if (controller.resendSeconds.value > 0) {
                  return Text(
                    "Resend email in ${controller.resendSeconds.value}s",
                    style: TextStyle(color: Colors.white54, fontSize: 13.sp),
                  );
                }

                return TextButton(
                  onPressed: () => controller.resendEmail(email),

                  child: const Text(
                    "Resend Email",
                    style: TextStyle(color: Color(0xff4A5BFF)),
                  ),
                );
              }),

              SizedBox(height: 20.h),

              /// BACK TO LOGIN
              TextButton(
                onPressed: () => Get.offAllNamed(Routes.LOGIN_SCREEN),

                child: const Text(
                  "Back to Login",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
