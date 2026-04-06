import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/login_screen_controller.dart';

class LoginPasswordField extends GetView<LoginScreenController> {
  const LoginPasswordField({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xff4A5BFF), Color(0xff6B4EFF)],
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),

        padding: const EdgeInsets.all(1), // gradient border thickness

        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12.r),
          ),

          child: TextField(
            obscureText: controller.isPasswordHidden.value,

            style: const TextStyle(color: Colors.white),

            decoration: InputDecoration(
              hintText: "Password",
              hintStyle: const TextStyle(color: Colors.white38),

              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),

              suffixIcon: IconButton(
                icon: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.white,
                ),
                onPressed: controller.togglePassword,
              ),
            ),

            onChanged: (v) {
              controller.password.value = v;
            },
          ),
        ),
      ),
    );
  }
}
