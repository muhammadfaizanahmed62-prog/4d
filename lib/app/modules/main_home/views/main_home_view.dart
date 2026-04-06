import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/account_page/views/account_page_view.dart';
import 'package:fourd_app/app/modules/cart_list/views/cart_list_view.dart';
import 'package:fourd_app/app/modules/categories_page/views/categories_page_view.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/modules/customizer_page/views/customizer_page_view.dart';
import 'package:fourd_app/app/modules/main_home/widgets/home_appbar.dart';
import 'package:fourd_app/app/modules/main_home/widgets/home_drawer.dart';
import 'package:fourd_app/app/modules/nav_home_main/views/nav_home_main_view.dart';
import 'package:get/get.dart';
import '../controllers/main_home_controller.dart';

class MainHomeView extends GetView<MainHomeController> {
  const MainHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const NavHomeMainView(),
      const CategoriesPageView(),
      const CartListView(),
      const CustomizerPageView(),
      const AccountPageView(),
    ];

    return Obx(() {
      return PopScope(
        canPop: false, // 🔥 IMPORTANT

        onPopInvokedWithResult: (didPop, result) async {
          // if (didPop) return;

          /// 🔥 TAB SWITCH HANDLE
          if (controller.currentIndex.value != 0) {
            if (controller.currentIndex.value == 3) {
              final customizerController = Get.find<CustomizerPageController>();

              if (customizerController.selectedShirt.value.isNotEmpty) {
                final shouldLeave = await customizerController.confirmExit();

                if (!shouldLeave) return;

                customizerController.resetCustomizer();
              }
            }

            controller.changeTab(0);
            return;
          }

          /// 🔥 EXIT DIALOG (UNCHANGED)
          final exit = await Get.dialog<bool>(
            
            Dialog(
              backgroundColor: const Color(0xff11152B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.exit_to_app,
                      color: Color(0xff4A5BFF),
                      size: 40,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Exit App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Are you sure you want to exit the application?",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        /// CANCEL
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Get.back(result: false);
                            },
                            child: const Text(
                              "Cancel",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        /// EXIT
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff4A5BFF),
                            ),
                            onPressed: () {
                              Get.back(result: true);
                            },
                            child: const Text(
                              "Exit",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );

          if (exit == true) {
            Get.back(); // 🔥 CLOSE APP
          }
        },

        child: Scaffold(
          key: controller.scaffoldKey,
          backgroundColor: const Color(0xff0B1026),

          appBar: const HomeAppBar(),

          drawer: HomeDrawer(),

          body: IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          ),

          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: const Color(0xff0B1026),
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeTab,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white54,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view),
                label: "Categories",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: "Cart",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.design_services),
                label: "Customizer",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Account",
              ),
            ],
          ),
        ),
      );
    });
  }
}
