import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/hoodies/views/hoodies_view.dart';
import 'package:fourd_app/app/modules/mugs/views/mugs_view.dart';
import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart';
import 'package:fourd_app/app/modules/nav_home_main/widgets/home_banner.dart';
import 'package:fourd_app/app/modules/nav_home_main/widgets/home_categories.dart';
import 'package:fourd_app/app/modules/nav_home_main/widgets/home_search_bar.dart';
import 'package:fourd_app/app/modules/nav_home_main/widgets/home_top_picks.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/wrap_refresh_indicator.dart';
import 'package:fourd_app/app/modules/shirts/views/shirts_view.dart';
import 'package:get/get.dart';

class NavHomeMainView extends StatefulWidget {
  const NavHomeMainView({super.key});

  @override
  State<NavHomeMainView> createState() => _NavHomeMainViewState();
}

class _NavHomeMainViewState extends State<NavHomeMainView>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<NavHomeMainController>();

  @override
  void initState() {
    super.initState();

    /// 🔥 INIT TAB CONTROLLER
    controller.initTabController(this);

    /// 🔥 HANDLE ARGUMENT (FROM GO NOW)
    if (Get.arguments != null) {
      final tab = Get.arguments["tabIndex"] ?? 0;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.changeTab(tab);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10.h),

            /// 🔍 SEARCH
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const HomeSearchBar(),
            ),

            SizedBox(height: 6.h),

            /// 🔥 TABS (FIXED)
            TabBar(
              controller: controller.tabController, // ✅ FIX
              isScrollable: true,
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: EdgeInsets.symmetric(vertical: 6.h),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              labelStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
              ),
              tabs: [
                _tab("🔥 Trending"),
                _tab("👕 T-Shirts"),
                _tab("👚 Hoodies"),
                _tab("☕ Mugs"),
              ],
            ),

            SizedBox(height: 10.h),

            /// 🔥 TAB VIEW (FIXED)
            Expanded(
              child: TabBarView(
                controller: controller.tabController, // ✅ FIX
                children: [
                  _homeContent(context),
                  const ShirtsView(),
                  const HoodiesView(),
                  const MugsView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      child: Text(text),
    );
  }

  Widget _homeContent(BuildContext context) {
    return WarpIndicator(
      onRefresh: controller.refreshHome,
      skyColor: Theme.of(context).scaffoldBackgroundColor,
      starsCount: 40,
      starColorGetter: (index) {
        return index % 2 == 0
            ? const Color(0xff4A5BFF)
            : const Color(0xff7A8BFF);
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(16.w),
        children: const [
          SizedBox(height: 10),
          HomeBanner(),
          SizedBox(height: 20),
          HomeCategories(),
          SizedBox(height: 20),
          HomeTopPicks(),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
