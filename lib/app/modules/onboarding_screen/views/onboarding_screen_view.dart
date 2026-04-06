import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/onboarding_screen/widgets/infinite_animated_button.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/onboarding_screen_controller.dart';

class OnboardingScreenView extends GetView<OnboardingScreenController> {
  const OnboardingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          /// PAGES
          Expanded(
            child: Obx(() {
              /// LOADING STATE
              if (controller.images.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              return PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,

                children: [
                  onboardingPage(
                    controller.images[0],
                    "Create Your Style",
                    "Design your own T-shirts, hoodies and caps with our powerful customizer.",
                  ),

                  onboardingPage(
                    controller.images[1],
                    "Choose Your Product",
                    "Pick from T-shirts, hoodies, caps and many more products to customize.",
                  ),

                  onboardingPage(
                    controller.images[2],
                    "Order Your Creation",
                    "Stay informed of your favorite events with timely notifications from us.",
                  ),
                ],
              );
            }),
          ),

          /// INDICATOR
          SmoothPageIndicator(
            controller: controller.pageController,
            count: 3,
            effect: ExpandingDotsEffect(
              dotHeight: 8.h,
              dotWidth: 8.w,
              activeDotColor: Colors.blue,
            ),
          ),

          SizedBox(height: 30.h),

          /// BUTTON
          Obx(() {
            bool firstPage = controller.currentPage.value == 0;

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),

              child: GestureDetector(
                onTap: controller.nextPage,

                child: InfiniteAnimatedButton(
                  text: firstPage ? "Get Started" : "Next",
                ),
              ),
            );
          }),

          SizedBox(height: 40.h),
        ],
      ),
    );
  }

  Widget onboardingPage(String image, String title, String desc) {
    return Column(
      children: [
        /// IMAGE + SKIP
        Stack(
          children: [
            /// IMAGE
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30.r),
                bottomRight: Radius.circular(30.r),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 500.h,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    /// IMAGE
                    CachedNetworkImage(
                      imageUrl: image,
                      fit: BoxFit.cover,

                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(color: Colors.grey),
                      ),

                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey.shade200,
                        child: Center(
                          child: Icon(
                            Icons.wifi_off,
                            size: 40.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),

                    /// GRADIENT OVERLAY
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                            Colors.black.withOpacity(0.40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// ANIMATED SKIP
            Positioned(
              top: 50.h,
              right: 20.w,
              child: TweenAnimationBuilder(
                tween: Tween(begin: 0.9, end: 1.1),
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,

                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },

                child: GestureDetector(
                  onTap: controller.skip,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.45),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 30.h),

        /// TITLE
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            title,
            style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
          ),
        ),

        SizedBox(height: 10.h),

        /// DESC
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
