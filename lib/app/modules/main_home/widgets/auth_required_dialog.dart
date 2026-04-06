import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/login_screen/controllers/login_screen_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class AuthRequiredDialog extends StatelessWidget {
  AuthRequiredDialog({super.key});

  final LoginScreenController loginScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xff11152B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),

      child: Padding(
        padding: EdgeInsets.all(24.w),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// ICON
            Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withOpacity(.15),
              ),
              child: Icon(
                Icons.person_outline,
                color: Colors.blue,
                size: 30.sp,
              ),
            ),

            SizedBox(height: 16.h),

            /// TITLE
            Text(
              "You're not logged in",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 8.h),

            /// MESSAGE
            Text(
              "Login or register to start customizing products and saving your designs.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white60, fontSize: 13.sp),
            ),

            SizedBox(height: 24.h),

            /// REGISTER BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(Routes.REGISTER_SCREEN);
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),

                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),

                  child: Text(
                    "Register",
                    style: TextStyle(fontSize: 15.sp, color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10.h),

            /// LOGIN BUTTON
            SizedBox(
              width: double.infinity,

              child: OutlinedButton(
                onPressed: () {
                  Get.toNamed(Routes.LOGIN_SCREEN);
                },

                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),

                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),

                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 15.sp, color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(height: 14.h),

            /// GOOGLE LOGIN
            SizedBox(
              width: double.infinity,

              child: Obx(() {
                return OutlinedButton.icon(
                  onPressed: loginScreenController.loading.value
                      ? null
                      : loginScreenController.loginWithGoogle,

                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  icon: loginScreenController.loading.value
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Image.asset("assets/images/google.png", width: 18.w),

                  label: Text(
                    loginScreenController.loading.value
                        ? "Signing in..."
                        : "Sign in with Google",
                    style: TextStyle(color: Colors.white, fontSize: 14.sp),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
