import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/login_screen_controller.dart';

class LoginGoogleButton extends StatelessWidget {
  const LoginGoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginScreenController>();

    return Obx(() {
      return Container(
        width: double.infinity,

        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xff4A5BFF), Color(0xff6B4EFF)],
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),

        padding: const EdgeInsets.all(1),

        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12.r),
          ),

          child: OutlinedButton.icon(
            /// disable button while loading
            onPressed: controller.loading.value
                ? null
                : controller.loginWithGoogle,

            style: OutlinedButton.styleFrom(
              side: BorderSide.none,
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),

            icon: controller.loading.value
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
              controller.loading.value
                  ? "Signing in..."
                  : "Sign up with Google",

              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      );
    });
  }
}
