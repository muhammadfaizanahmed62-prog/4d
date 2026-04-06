import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/register_primary_button.dart';

import 'package:get/get.dart';

import '../controllers/register_password_screen_controller.dart';

class RegisterPasswordScreenView
    extends GetView<RegisterPasswordScreenController> {
  RegisterPasswordScreenView({super.key});
  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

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
                SizedBox(height: 10.h),

                /// BACK
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: regController.previousStep,
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(.06),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 40.h),

                /// ICON
                Container(
                  width: 90.w,
                  height: 90.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffF6E2B3),
                  ),
                  child: Icon(Icons.lock, size: 40.sp, color: Colors.orange),
                ),

                SizedBox(height: 30.h),

                /// TITLE
                Text(
                  "Create a password",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10.h),

                Text(
                  "Choose a secure password for your account.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60, fontSize: 14.sp),
                ),

                SizedBox(height: 40.h),

                /// PASSWORD FIELD
                TextField(
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: Colors.white.withOpacity(.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  onChanged: (v) => controller.password.value = v,
                ),

                SizedBox(height: 20.h),

                /// CONFIRM PASSWORD
                TextField(
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Confirm password",
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: Colors.white.withOpacity(.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  onChanged: (v) => controller.confirmPassword.value = v,
                ),

                SizedBox(height: 80.h),

                /// BUTTON
                Obx(
                  () => registerPrimaryButton(
                    text: controller.loading.value ? "Creating..." : "Continue",
                    onTap: controller.loading.value
                        ? () {}
                        : controller.createAccount,
                  ),
                ),

                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
