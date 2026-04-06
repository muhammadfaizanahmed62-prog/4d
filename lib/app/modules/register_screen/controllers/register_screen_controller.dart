import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreenController extends GetxController {
  /// COUNTRY
  RxString countryName = "".obs;
  RxString countryCode = "".obs;
  RxString countryFlag = "".obs;

  /// NAME
  RxString fullName = "".obs;

  /// ADDRESS
  RxString street = "".obs;
  RxString apartment = "".obs;
  RxString city = "".obs;
  RxString state = "".obs;
  RxString zip = "".obs;
  RxInt currentPage = 0.obs;

  /// NOTIFICATIONS
  RxBool notificationsEnabled = false.obs;
  RxString fcmToken = "".obs;

  /// EMAIL
  RxString email = "".obs;

  /// PAGE CONTROLLER
  final PageController pageController = PageController();

  /// NEXT STEP
  void nextStep() {
    currentPage.value++;
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  /// PREVIOUS STEP
  void previousStep() {
    currentPage.value--;
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }
}
