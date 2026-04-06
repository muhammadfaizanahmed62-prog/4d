import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/login_screen_controller.dart';

class LoginPrimaryButton extends GetView<LoginScreenController> {
  const LoginPrimaryButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: double.infinity,

        child: ElevatedButton(
          onPressed: controller.loadingTwo.value ? null : controller.login,

          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff4A5BFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
          ),

          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h),

            child: controller.loadingTwo.value
                ? SizedBox(
                    height: 20.h,
                    width: 20.h,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
