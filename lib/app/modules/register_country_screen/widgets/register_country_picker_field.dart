import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_country_screen/controllers/register_country_screen_controller.dart';
import 'package:get/get.dart';
import 'package:country_picker/country_picker.dart';

class RegisterCountryPickerField
    extends GetView<RegisterCountryScreenController> {
  const RegisterCountryPickerField({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showCountryPicker(
          context: context,

          countryListTheme: CountryListThemeData(
            backgroundColor: const Color(0xff0B1026),
            textStyle: const TextStyle(color: Colors.white),
            borderRadius: BorderRadius.circular(20),
          ),

          onSelect: (country) {
            controller.setCountry(
              country.name,
              "+${country.phoneCode}",
              country.flagEmoji,
            );
          },
        );
      },

      child: Container(
        height: 60.h,

        padding: EdgeInsets.symmetric(horizontal: 16.w),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          color: Colors.white.withOpacity(.05),
          border: Border.all(color: Colors.white12),
        ),

        child: Obx(() {
          if (controller.countryName.isEmpty) {
            return Row(
              children: [
                const Icon(Icons.flag, color: Colors.white38),
                SizedBox(width: 10.w),
                const Text(
                  "Country of Residence",
                  style: TextStyle(color: Colors.white38),
                ),
                const Spacer(),
                const Icon(Icons.keyboard_arrow_down, color: Colors.white38),
              ],
            );
          }

          return Row(
            children: [
              Text(
                controller.countryFlag.value,
                style: TextStyle(fontSize: 20.sp),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: Text(
                  controller.countryName.value,
                  style: const TextStyle(color: Colors.white),
                ),
              ),

              const Icon(Icons.keyboard_arrow_down, color: Colors.white38),
            ],
          );
        }),
      ),
    );
  }
}
