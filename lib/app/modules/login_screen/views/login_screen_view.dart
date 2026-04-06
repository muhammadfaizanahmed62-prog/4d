import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/login_screen/widgets/login_email_field.dart';
import 'package:fourd_app/app/modules/login_screen/widgets/login_google_button.dart';
import 'package:fourd_app/app/modules/login_screen/widgets/login_password_field.dart';
import 'package:fourd_app/app/modules/login_screen/widgets/login_primary_button.dart';
import 'package:fourd_app/app/routes/app_pages.dart';

import 'package:get/get.dart';

import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 28.w),

          child: Column(
            children: [
              SizedBox(height: 60.h),

              /// LOGO
              Image.asset("assets/images/logo.png", width: 100.w),

              SizedBox(height: 20.h),

              Text(
                "Login to Your Account",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 30.h),

              /// GOOGLE BUTTON
              const LoginGoogleButton(),

              SizedBox(height: 20.h),

              Text(
                "Or Sign in With",
                style: TextStyle(color: Colors.white38, fontSize: 13.sp),
              ),

              SizedBox(height: 20.h),

              /// EMAIL FIELD
              LoginEmailField(),

              SizedBox(height: 18.h),

              /// PASSWORD FIELD
              LoginPasswordField(),

              SizedBox(height: 8.h),

              /// REMEMBER + FORGOT
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => Row(
                      children: [
                        Checkbox(
                          value: controller.rememberMe.value,
                          onChanged: (v) {
                            controller.toggleRemember();
                          },
                          activeColor: Color(0xff4A5BFF),
                        ),

                        Text(
                          "Keep me Logged In",
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.FORGOT_PASSWORD);
                    },
                    child: Text(
                      "Forget Password ?",
                      style: TextStyle(
                        color: Color(0xff4A5BFF),
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              /// LOGIN BUTTON
              const LoginPrimaryButton(),

              SizedBox(height: 20.h),

              GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.REGISTER_SCREEN);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an Account ? ",
                      style: TextStyle(color: Colors.white60, fontSize: 13.sp),
                    ),

                    Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Color(0xff4A5BFF),
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
