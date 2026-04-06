import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_email_screen/widgets/register_email_field.dart';
import 'package:fourd_app/app/modules/register_email_verify/controllers/register_email_verify_controller.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/register_primary_button.dart';

import 'package:get/get.dart';

import '../controllers/register_email_screen_controller.dart';

class RegisterEmailScreenView extends GetView<RegisterEmailScreenController> {
  RegisterEmailScreenView({super.key});
  final RegisterEmailVerifyController emailController =
      Get.find<RegisterEmailVerifyController>();
  @override
  Widget build(BuildContext context) {
    final RegisterScreenController regController =
        Get.find<RegisterScreenController>();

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
                  child: Icon(
                    Icons.alternate_email,
                    size: 40.sp,
                    color: Colors.orange,
                  ),
                ),

                SizedBox(height: 30.h),

                /// TITLE
                Text(
                  "What's your email?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 10.h),

                /// SUBTITLE
                Text(
                  "We'll send order updates and account notifications to this email.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.white60),
                ),

                SizedBox(height: 40.h),

                /// EMAIL FIELD
                registerEmailField(
                  onChanged: (v) => controller.email.value = v,
                ),

                SizedBox(height: 80.h),

                /// CONTINUE
                Obx(
                  () => registerPrimaryButton(
                    text: controller.loading.value ? "Sending..." : "Continue",
                    onTap: controller.loading.value
                        ? () {}
                        : controller.continueStep,
                  ),
                ),

                SizedBox(height: 30.h),

                Text(
                  "Your email helps us keep you updated about your custom orders.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.sp, color: Colors.white38),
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
