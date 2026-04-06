import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      body: Stack(
        children: [
          /// background glow
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [Color(0xff1B2A6B), Color(0xff0B1026)],
                radius: 1.2,
              ),
            ),
          ),

          /// main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// LOGO ANIMATION
                AnimatedBuilder(
                  animation: controller.rotateController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: controller.rotateController.value * 6.28,
                      child: child,
                    );
                  },

                  child: AnimatedBuilder(
                    animation: controller.glowController,
                    builder: (context, child) {
                      double glow = controller.glowController.value;

                      return Container(
                        width: 150.w,
                        height: 150.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.4 + glow * 0.6),
                              blurRadius: 30 + glow * 40,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },

                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        /// rotating neon ring
                        Container(
                          width: 150.w,
                          height: 150.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.blueAccent.withOpacity(.5),
                              width: 2,
                            ),
                          ),
                        ),

                        /// logo
                        Image.asset("assets/images/logo.png", width: 90.w),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 40.h),

                /// TEXT BOUNCE ANIMATION
                TweenAnimationBuilder(
                  tween: Tween(begin: -80.0, end: 0.0),
                  duration: const Duration(milliseconds: 1800),
                  curve: Curves.bounceOut,
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, value),
                      child: child,
                    );
                  },
                  child: Text(
                    "4 Dimensions",
                    style: GoogleFonts.orbitron(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                SizedBox(height: 60.h),

                /// LOTTIE LOADING
                Obx(
                  () => Column(
                    children: [
                      SizedBox(
                        height: 120.h,
                        child: Lottie.asset(
                          "assets/animations/loader.json",
                          repeat: true,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        "${(controller.progress.value * 100).toInt()} %",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
