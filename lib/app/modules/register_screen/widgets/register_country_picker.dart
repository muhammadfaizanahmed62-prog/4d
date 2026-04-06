import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/register_screen_controller.dart';

class RegisterCountryPicker extends GetView<RegisterScreenController> {
  const RegisterCountryPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          "Country",
          style: TextStyle(color: Colors.white70, fontSize: 13.sp),
        ),

        SizedBox(height: 8.h),

        GestureDetector(
          onTap: () {
            showCountryPicker(
              context: context,

              showPhoneCode: true,

              countryListTheme: CountryListThemeData(
                backgroundColor: const Color(0xff0B1026),

                textStyle: const TextStyle(color: Colors.white),

                searchTextStyle: const TextStyle(color: Colors.white),

                inputDecoration: InputDecoration(
                  hintText: "Search country",

                  hintStyle: const TextStyle(color: Colors.white38),

                  filled: true,
                  fillColor: Colors.white.withOpacity(.06),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              onSelect: (Country country) {
                controller.countryName.value = country.name;

                controller.countryCode.value = "+${country.phoneCode}";

                controller.countryFlag.value = country.flagEmoji;
              },
            );
          },

          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: Colors.white.withOpacity(.05),
            ),

            child: Row(
              children: [
                /// FLAG
                Obx(
                  () => Text(
                    controller.countryFlag.value,
                    style: TextStyle(fontSize: 20.sp),
                  ),
                ),

                SizedBox(width: 12.w),

                /// COUNTRY NAME
                Expanded(
                  child: Obx(
                    () => Text(
                      controller.countryName.value,
                      style: TextStyle(color: Colors.white, fontSize: 14.sp),
                    ),
                  ),
                ),

                /// ARROW
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white70,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
