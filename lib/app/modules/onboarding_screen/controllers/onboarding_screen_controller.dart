import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreenController extends GetxController {
  //TODO: Implement OnboardingScreenController

  final PageController pageController = PageController();

  RxInt currentPage = 0.obs;
  RxList<String> images = <String>[].obs;
  RxBool isLoading = true.obs;

  /// 🔥 FETCH IMAGES FROM FIREBASE
  Future<void> loadImages() async {
    try {
      final storage = FirebaseStorage.instance;

      final url1 = await storage
          .ref("onboarding/onboarding1.jpg")
          .getDownloadURL();
      final url2 = await storage
          .ref("onboarding/onboarding2.jpg")
          .getDownloadURL();
      final url3 = await storage
          .ref("onboarding/onboarding3.jpg")
          .getDownloadURL();

      images.value = [url1, url2, url3];
    } catch (e) {
      print("Firebase image error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  Future<void> nextPage() async {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("onboarding_seen", true);

      Get.offAllNamed(Routes.MAIN_HOME);
    }
  }

  void skip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("onboarding_seen", true);

    Get.offAllNamed(Routes.MAIN_HOME);
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    loadImages();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
