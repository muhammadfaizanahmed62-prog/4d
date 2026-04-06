import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:get/get.dart';

class RegisterNotificationScreenController extends GetxController {
  RxBool loading = false.obs;
  RxInt currentPage = 0.obs;

  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final PageController pageController = PageController();

  /// ENABLE NOTIFICATIONS
  Future<void> enableNotifications() async {
    try {
      loading.value = true;

      NotificationSettings settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        /// GET TOKEN
        String? token = await _messaging.getToken();

        /// SAVE IN REGISTER FLOW
        regController.notificationsEnabled.value = true;
        regController.fcmToken.value = token ?? "";

        Get.snackbar(
          "Notifications Enabled",
          "You will receive important updates",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withOpacity(.9),
          colorText: Colors.white,
        );

        regController.nextStep();
      } else {
        Get.snackbar(
          "Permission Denied",
          "Notifications are disabled",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.orange.withOpacity(.9),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to enable notifications",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
    } finally {
      loading.value = false;
    }
  }

  /// SKIP NOTIFICATIONS
  Future<void> skip() async {
    regController.notificationsEnabled.value = false;

    Get.snackbar(
      "Notifications Skipped",
      "You can enable them later in settings",
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.orange.withOpacity(.9),
      colorText: Colors.white,
    );

    regController.nextStep();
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
