import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fourd_app/app/routes/app_pages.dart';

class SplashScreenController extends GetxController
    with GetTickerProviderStateMixin {
  RxDouble progress = 0.0.obs;

  late AnimationController rotateController;
  late AnimationController glowController;

  @override
  void onInit() {
    super.onInit();

    rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    startLoading();
  }

  void startLoading() {
    Timer.periodic(const Duration(milliseconds: 100), (timer) async {
      progress.value += 0.02;

      /// 50% → start logo rotation
      if (progress.value >= 0.5 && !rotateController.isAnimating) {
        rotateController.repeat();
      }

      if (progress.value >= 1) {
        timer.cancel();

        /// smoothly return to 0° position
        await rotateController.animateTo(
          0,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOut,
        );

        final prefs = await SharedPreferences.getInstance();
        bool seen = prefs.getBool("onboarding_seen") ?? false;

        Future.delayed(const Duration(milliseconds: 500), () {
          if (seen) {
            Get.offAllNamed(Routes.MAIN_HOME);
          } else {
            Get.offAllNamed(Routes.ONBOARDING_SCREEN);
          }
        });
      }
    });
  }

  @override
  void onClose() {
    rotateController.dispose();
    glowController.dispose();
    super.onClose();
  }
}
