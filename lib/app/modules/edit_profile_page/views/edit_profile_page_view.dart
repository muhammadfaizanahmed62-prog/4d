import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/wrap_refresh_indicator.dart';
import 'package:get/get.dart';
import '../controllers/edit_profile_page_controller.dart';

class EditProfilePageView extends GetView<EditProfilePageController> {
  EditProfilePageView({super.key});

  final isDark = Get.isDarkMode;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: controller.confirmExit,

      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,

          title: Text(
            "Edit Profile",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),

          leading: Obx(
            () => IconButton(
              onPressed: controller.cancelLoadingArrow.value
                  ? null
                  : controller.goBackWithLoadingArrow,

              icon: controller.cancelLoadingArrow.value
                  ? SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: CircularProgressIndicator(
                        color: isDark ? Colors.white : Colors.black,
                        strokeWidth: 2,
                      ),
                    )
                  : Icon(
                      Icons.arrow_back_ios_new,
                      color: isDark ? Colors.white : Colors.black,
                    ),
            ),
          ),
        ),

        body: SafeArea(
          child: Obx(() {
            if (controller.pageLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return WarpIndicator(
              onRefresh: controller.refreshHome,

              /// background sky color
              skyColor: Theme.of(context).scaffoldBackgroundColor,

              /// stars
              starsCount: 40,

              /// blue + purple stars
              starColorGetter: (index) {
                if (index % 2 == 0) {
                  return const Color(0xff4A5BFF); // blue
                } else {
                  return const Color(0xff7A8BFF); // purple
                }
              },
              child: ListView(
                padding: EdgeInsets.all(20.w),
                children: [
                  /// PROFILE SECTION CARD
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xff141A3A) : Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      children: [
                        _field(
                          "Full Name",
                          Icons.person_outline,
                          controller.nameController,
                          enabled: controller.provider.value != "google",
                        ),
                        if (controller.provider.value == "google")
                          Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: Text(
                              "Name is managed by Google",
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),

                        _field(
                          "Street",
                          Icons.home_outlined,
                          controller.streetController,
                        ),

                        _field(
                          "Apartment",
                          Icons.apartment_outlined,
                          controller.apartmentController,
                        ),

                        _field(
                          "City",
                          Icons.location_city_outlined,
                          controller.cityController,
                        ),

                        _field(
                          "State",
                          Icons.map_outlined,
                          controller.stateController,
                        ),

                        _field(
                          "Postal Code",
                          Icons.pin_drop_outlined,
                          controller.zipController,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),

                  /// SAVE BUTTON
                  Obx(
                    () => _gradientButton(
                      text: "Save Changes",
                      loading: controller.loading.value,
                      onTap: controller.saveProfile,
                    ),
                  ),

                  SizedBox(height: 12.h),

                  /// CANCEL BUTTON
                  _outlineButton(
                    text: "Cancel",
                    onTap: controller.goBackWithLoading,
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  /// FIELD DESIGN
  Widget _field(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool enabled = true,
  }) {
    final isDark = Get.isDarkMode;
    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),

      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),

          /// gradient border
          gradient: const LinearGradient(
            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
          ),
        ),

        child: Container(
          margin: const EdgeInsets.all(1.3),
          padding: EdgeInsets.symmetric(horizontal: 12.w),

          decoration: BoxDecoration(
            color: isDark ? const Color(0xff0B1026) : Colors.white,
            borderRadius: BorderRadius.circular(14.r),
          ),

          child: TextField(
            controller: controller,
            enabled: enabled,

            style: TextStyle(color: isDark ? Colors.white : Colors.black),

            decoration: InputDecoration(
              icon: Icon(icon, color: isDark ? Colors.white70 : Colors.black54),
              labelText: label,
              labelStyle: TextStyle(
                color: isDark ? Colors.white54 : Colors.black54,
              ),
              border: InputBorder.none,
            ),

            onChanged: (_) {
              Get.find<EditProfilePageController>().hasChanges.value = true;
            },
          ),
        ),
      ),
    );
  }

  /// GRADIENT BUTTON
  Widget _gradientButton({
    required String text,
    required VoidCallback onTap,
    bool loading = false,
  }) {
    return GestureDetector(
      onTap: loading ? null : onTap,

      child: Container(
        height: 55.h,
        width: double.infinity,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: const LinearGradient(
            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
          ),
        ),

        child: Center(
          child: loading
              ? const CircularProgressIndicator(color: Colors.white)
              : Text(
                  text,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
    );
  }

  /// OUTLINE BUTTON
  Widget _outlineButton({required String text, required VoidCallback onTap}) {
    final isDark = Get.isDarkMode;
    return Obx(
      () => GestureDetector(
        onTap: controller.cancelLoading.value ? null : onTap,

        child: Container(
          height: 55.h,
          width: double.infinity,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: isDark ? Colors.white24 : Colors.black26),
          ),

          child: Center(
            child: controller.cancelLoading.value
                ? CircularProgressIndicator(
                    color: isDark ? Colors.white : Colors.black,
                  )
                : Text(
                    text,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: isDark ? Colors.white70 : Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
