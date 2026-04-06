import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),

            Text(
              "Forgot Password",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26.sp,
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "Enter your email address and we will send you a password reset link.",
              style: TextStyle(color: Colors.white54, fontSize: 13.sp),
            ),

            SizedBox(height: 40.h),

            /// EMAIL FIELD
            _emailField(),

            SizedBox(height: 30.h),

            /// BUTTON
            _nextButton(),
          ],
        ),
      ),
    );
  }

  Widget _emailField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: const LinearGradient(
          colors: [Color(0xff4A5BFF), Color(0xff6B4EFF)],
        ),
      ),

      child: Container(
        margin: const EdgeInsets.all(1.3),
        padding: EdgeInsets.symmetric(horizontal: 12.w),

        decoration: BoxDecoration(
          color: const Color(0xff0B1026),
          borderRadius: BorderRadius.circular(12.r),
        ),

        child: TextField(
          controller: controller.emailController,

          style: const TextStyle(color: Colors.white),

          decoration: const InputDecoration(
            border: InputBorder.none,
            hintText: "Enter your email",
            hintStyle: TextStyle(color: Colors.white54),
            icon: Icon(Icons.email_outlined, color: Colors.white54),
          ),
        ),
      ),
    );
  }

  Widget _nextButton() {
    return Obx(() {
      return GestureDetector(
        onTap: controller.loading.value ? null : controller.sendResetEmail,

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
            child: controller.loading.value
                ? SizedBox(
                    width: 22.w,
                    height: 22.w,
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    "Continue",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      );
    });
  }
}
