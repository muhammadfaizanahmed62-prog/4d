import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_email_verify/widgets/verify_primary_button.dart';

import 'package:get/get.dart';

import '../controllers/register_email_verify_controller.dart';

class RegisterEmailVerifyView extends GetView<RegisterEmailVerifyController> {
  const RegisterEmailVerifyView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 28.w),

            child: Column(
              children: [
                SizedBox(height: 60.h),

                /// ICON
                Container(
                  width: 100.w,
                  height: 100.w,

                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffF6E2B3),
                  ),

                  child: Icon(
                    Icons.mark_email_read,
                    size: 50.sp,
                    color: Colors.orange,
                  ),
                ),

                SizedBox(height: 30.h),

                /// TITLE
                Text(
                  "Verify Your Email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12.h),

                /// DESCRIPTION
                Text(
                  "We have sent a verification link to your email address. Please open your email and click the link to verify your account.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60, fontSize: 14.sp),
                ),

                SizedBox(height: 40.h),

                /// VERIFIED BUTTON
                Obx(
                  () => verifyPrimaryButton(
                    text: controller.loading.value
                        ? "Checking..."
                        : "I Am Verified",
                    onTap: controller.loading.value
                        ? () {}
                        : controller.checkVerification,
                  ),
                ),

                SizedBox(height: 20.h),

                /// RESEND
                GestureDetector(
                  onTap: controller.resendEmail,

                  child: Text(
                    "Resend Verification Email",
                    style: TextStyle(color: Colors.blueAccent, fontSize: 14.sp),
                  ),
                ),

                SizedBox(height: 30.h),

                Text(
                  "Make sure to check your spam folder if you don't see the email.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 12.sp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
