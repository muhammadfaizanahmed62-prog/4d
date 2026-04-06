import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/account_page/controllers/account_page_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/logout_dialog.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class HomeDrawer extends StatelessWidget {
  HomeDrawer({super.key});

  final accountController = Get.find<AccountPageController>();

  /// GLASS TILE
  Widget glassTile(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: Colors.white.withOpacity(.05),
              border: Border.all(color: Colors.white.withOpacity(.08)),
            ),

            child: ListTile(
              onTap: onTap,

              leading: Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),

                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),
                child: Icon(icon, color: Colors.white, size: 18.sp),
              ),

              title: Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),

              trailing: Icon(
                Icons.arrow_forward_ios,
                color: Colors.white38,
                size: 14.sp,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// SUB MENU
  Widget subTile(String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(left: 60.w),

      child: ListTile(
        onTap: onTap,

        title: Text(
          title,
          style: TextStyle(color: Colors.white70, fontSize: 13.sp),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white24,
          size: 12,
        ),
      ),
    );
  }

  Widget lockedTile(IconData icon, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),

        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            color: Colors.white.withOpacity(.03),
            border: Border.all(color: Colors.white.withOpacity(.05)),
          ),

          child: ListTile(
            leading: Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: Colors.white.withOpacity(.1),
              ),
              child: Icon(
                Icons.lock_outline,
                color: Colors.white54,
                size: 18.sp,
              ),
            ),

            title: Text(
              title,
              style: TextStyle(color: Colors.white54, fontSize: 14.sp),
            ),

            subtitle: const Text(
              "Login to enable this feature",
              style: TextStyle(color: Colors.white38, fontSize: 11),
            ),

            onTap: () {
              Get.rawSnackbar(
                snackPosition: SnackPosition.TOP,
                backgroundColor: Colors.transparent,
                margin: const EdgeInsets.all(12),
                borderRadius: 16,
                duration: const Duration(seconds: 2),

                messageText: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),

                    gradient: const LinearGradient(
                      colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff4A5BFF).withOpacity(.35),
                        blurRadius: 16,
                        spreadRadius: 1,
                      ),
                    ],
                  ),

                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        color: Colors.white,
                        size: 26,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Login Required",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),

                            SizedBox(height: 2),

                            Text(
                              "Please login to use this feature",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// EXPANDABLE TILE
  Widget expandableTile(IconData icon, String title, List<Widget> children) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: Colors.white.withOpacity(.05),
              border: Border.all(color: Colors.white.withOpacity(.08)),
            ),

            child: Theme(
              data: ThemeData().copyWith(dividerColor: Colors.transparent),

              child: ExpansionTile(
                collapsedIconColor: Colors.white54,
                iconColor: Colors.white,

                leading: Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),

                    gradient: const LinearGradient(
                      colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                    ),
                  ),
                  child: Icon(icon, color: Colors.white, size: 18.sp),
                ),

                title: Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xff0B1026),

      child: SafeArea(
        child: Column(
          children: [
            /// HEADER
            SizedBox(height: 20.h),

            Container(
              padding: EdgeInsets.all(3.w),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),

                gradient: const LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),

              child: Container(
                width: 80.w,
                height: 80.w,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: const Color(0xff0B1026),
                ),

                child: Image.asset(
                  "assets/images/logo.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(height: 12.h),

            Text(
              "4 Dimensions",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20.h),

            const Divider(color: Colors.white12),

            /// MENU
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  /// CUSTOMIZER
                  expandableTile(Icons.design_services, "Customizer", [
                    subTile("Design Shirt", () {}),
                    subTile("Design Hoodie", () {}),
                    subTile("Design Mug", () {}),
                  ]),

                  /// ORDERS
                  expandableTile(Icons.shopping_bag_outlined, "My Orders", [
                    subTile("Orders", () {}),
                    subTile("Track Orders", () {}),
                  ]),

                  /// DESIGNS
                  expandableTile(Icons.palette_outlined, "My Designs", [
                    subTile("Saved Designs", () {
                      Get.toNamed(Routes.SAVED_DESIGN);
                    }),
                  ]),

                  glassTile(Icons.favorite_border, "Wishlist", () {
                    Get.toNamed(Routes.WISHLIST);
                  }),

                  SizedBox(height: 10.h),

                  const Divider(color: Colors.white12),

                  Obx(() {
                    final logged = accountController.isLoggedIn.value;

                    if (!logged) {
                      return lockedTile(Icons.person_outline, "Profile");
                    }

                    return glassTile(Icons.person_outline, "Profile", () {
                      Get.back();
                      Get.toNamed(Routes.EDIT_PROFILE_PAGE);
                    });
                  }),
                  Obx(() {
                    final logged = accountController.isLoggedIn.value;

                    if (!logged) {
                      return lockedTile(Icons.location_on_outlined, "Address");
                    }

                    return glassTile(Icons.location_on_outlined, "Address", () {
                      Get.back();
                      Get.toNamed(Routes.ADDRESS_PAGE);
                    });
                  }),
                  glassTile(Icons.notifications_none, "Notifications", () {
                    Get.toNamed(Routes.NOTIFICATION_PAGE);
                  }),

                  SizedBox(height: 10.h),

                  const Divider(color: Colors.white12),

                  glassTile(Icons.notifications_none, "Support", () {
                    Get.toNamed(Routes.SUPPORT);
                  }),
                  expandableTile(Icons.palette_outlined, "App Info", [
                    subTile("About App", () {
                      Get.toNamed(Routes.ABOUT_APP);
                    }),
                    subTile("Privacy Policy", () {}),
                    subTile("Terms & Conditions", () {}),
                  ]),
                ],
              ),
            ),

            /// LOGOUT
            Obx(() {
              final logged = accountController.isLoggedIn.value;

              /// USER LOGGED IN
              if (logged) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),

                  child: GestureDetector(
                    onTap: () {
                      Get.dialog(
                        LogoutDialog(
                          onLogout: () {
                            Get.back(); // close dialog
                            accountController.logout();
                          },
                        ),
                      );
                    },

                    child: Container(
                      height: 50.h,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),

                        gradient: const LinearGradient(
                          colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                        ),
                      ),

                      child: Center(
                        child: Text(
                          "Logout",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }

              /// USER LOGGED OUT
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),

                child: Column(
                  children: [
                    glassTile(Icons.login, "Login", () {
                      Get.back();
                      Get.toNamed(Routes.LOGIN_SCREEN);
                    }),

                    SizedBox(height: 8.h),

                    glassTile(Icons.person_add_outlined, "Create Account", () {
                      Get.back();
                      Get.toNamed(Routes.REGISTER_SCREEN);
                    }),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
