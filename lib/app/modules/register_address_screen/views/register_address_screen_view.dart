import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_address_screen/widgets/register_address_field.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/register_primary_button.dart';

import 'package:get/get.dart';

import '../controllers/register_address_screen_controller.dart';

class RegisterAddressScreenView
    extends GetView<RegisterAddressScreenController> {
  RegisterAddressScreenView({super.key});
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
                  child: Icon(
                    Icons.location_on,
                    size: 40.sp,
                    color: Colors.orange,
                  ),
                ),

                SizedBox(height: 30.h),

                /// TITLE
                Text(
                  "Where should we deliver?",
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
                  "Enter your delivery address for your custom clothing orders.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.white60),
                ),

                SizedBox(height: 40.h),

                /// STREET
                registerAddressField(
                  hint: "Street Address",
                  icon: Icons.home_outlined,
                  onChanged: (v) => controller.street.value = v,
                ),

                SizedBox(height: 16.h),

                /// APARTMENT
                registerAddressField(
                  hint: "Apartment / Suite (optional)",
                  icon: Icons.apartment_outlined,
                  onChanged: (v) => controller.apartment.value = v,
                ),

                SizedBox(height: 16.h),

                /// CITY
                registerAddressField(
                  hint: "City",
                  icon: Icons.location_city,
                  onChanged: (v) => controller.city.value = v,
                ),

                SizedBox(height: 16.h),

                /// STATE
                registerAddressField(
                  hint: "State / Province",
                  icon: Icons.map_outlined,
                  onChanged: (v) => controller.state.value = v,
                ),

                SizedBox(height: 16.h),

                /// ZIP
                registerAddressField(
                  hint: "Postal Code",
                  icon: Icons.local_post_office_outlined,
                  onChanged: (v) => controller.zip.value = v,
                ),

                SizedBox(height: 80.h),

                /// CONTINUE
                Obx(
                  () => registerPrimaryButton(
                    text: controller.loading.value ? "Saving..." : "Continue",
                    onTap: controller.loading.value
                        ? () {}
                        : controller.continueStep,
                  ),
                ),

                SizedBox(height: 30.h),

                Text(
                  "Your address helps us deliver your custom designs safely.",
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
