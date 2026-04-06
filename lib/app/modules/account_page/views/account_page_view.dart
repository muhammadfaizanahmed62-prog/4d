import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/account_page/widgets/account_header.dart';
import 'package:fourd_app/app/modules/account_page/widgets/account_item_tile.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/logout_dialog.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/wrap_refresh_indicator.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:fourd_app/app/services/theme_controller.dart';
import 'package:get/get.dart';

import '../controllers/account_page_controller.dart';

class AccountPageView extends GetView<AccountPageController> {
  const AccountPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final mainController = Get.find<MainHomeController>();
    final themeController = Get.find<ThemeController>();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (mainController.currentIndex.value != 0) {
          mainController.changeTab(0);
          return;
        }
        Get.back();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        body: SafeArea(
          child: WarpIndicator(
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
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(20.w),

              children: [
                /// HEADER
                const AccountHeader(),

                SizedBox(height: 30.h),

                /// ACCOUNT SECTION
                Text(
                  "Account",
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.color?.withOpacity(0.7),
                  ),
                ),

                SizedBox(height: 10.h),

                Obx(() {
                  final isLogged = controller.isLoggedIn.value;

                  return AccountItemTile(
                    icon: isLogged ? Icons.person_outline : Icons.lock_outline,
                    title: "Edit Profile",
                    subtitle: !isLogged ? "Login to enable this feature" : null,
                    onTap: isLogged
                        ? controller.openEditProfile
                        : () {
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
                                    colors: [
                                      Color(0xff4A5BFF),
                                      Color(0xff7A8BFF),
                                    ],
                                  ),

                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xff4A5BFF,
                                      ).withOpacity(.35),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                            "Please login to edit your profile",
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
                    disabled: !isLogged,
                  );
                }),

                Obx(() {
                  final isLogged = controller.isLoggedIn.value;

                  return AccountItemTile(
                    icon: isLogged
                        ? Icons.location_on_outlined
                        : Icons.lock_outline,
                    title: "Address",
                    subtitle: !isLogged ? "Login to enable this feature" : null,
                    disabled: !isLogged,
                    onTap: isLogged
                        ? () {
                            Get.toNamed(Routes.ADDRESS_PAGE);
                          }
                        : () {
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
                                    colors: [
                                      Color(0xff4A5BFF),
                                      Color(0xff7A8BFF),
                                    ],
                                  ),

                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xff4A5BFF,
                                      ).withOpacity(.35),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                            "Please login to manage your address",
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
                  );
                }),

                AccountItemTile(
                  icon: Icons.notifications_none,
                  title: "Notifications",
                  trailing: Obx(
                    () => Switch(
                      value: mainController.notificationsEnabled.value,
                      onChanged: (value) async {
                        await mainController.toggleNotifications(value);
                      },
                    ),
                  ),
                ),
                Obx(
                  () => AccountItemTile(
                    icon: themeController.isDark.value
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    title: "Dark Mode",
                    trailing: Switch(
                      value: themeController.isDark.value,
                      onChanged: (value) {
                        themeController.toggleTheme(value);
                      },
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                /// APP SECTION
                Text(
                  "App",
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                    fontSize: 14.sp,
                  ),
                ),

                SizedBox(height: 10.h),

                AccountItemTile(
                  icon: Icons.palette_outlined,
                  title: "My Custom Designs",
                  onTap: () {
                    Get.toNamed(Routes.SAVED_DESIGN);
                  },
                ),

                AccountItemTile(
                  icon: Icons.shopping_bag_outlined,
                  title: "My Orders",
                  onTap: () {
                    Get.toNamed(Routes.MY_ORDERS);
                  },
                ),

                AccountItemTile(
                  icon: Icons.favorite_border,
                  title: "Wishlist",
                  onTap: () {
                    Get.toNamed(Routes.WISHLIST);
                  },
                ),

                SizedBox(height: 30.h),

                /// SUPPORT
                AccountItemTile(
                  icon: Icons.support_agent_outlined,
                  title: "Support",
                  onTap: () {
                    Get.toNamed(Routes.SUPPORT);
                  },
                ),

                Obx(() {
                  /// USER LOGGED IN
                  if (controller.isLoggedIn.value) {
                    return AccountItemTile(
                      icon: Icons.logout,
                      title: "Logout",
                      onTap: () {
                        Get.dialog(
                          LogoutDialog(
                            onLogout: () {
                              Get.back();
                              controller.logout();
                            },
                          ),
                        );
                      },
                      isLogout: true,
                    );
                  }

                  /// USER LOGGED OUT
                  return Column(
                    children: [
                      AccountItemTile(
                        icon: Icons.login,
                        title: "Login",
                        onTap: () {
                          Get.toNamed(Routes.LOGIN_SCREEN);
                        },
                      ),

                      AccountItemTile(
                        icon: Icons.person_add_outlined,
                        title: "Create Account",
                        onTap: () {
                          Get.toNamed(Routes.REGISTER_SCREEN);
                        },
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
