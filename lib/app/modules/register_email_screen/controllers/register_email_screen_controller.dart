import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';

class RegisterEmailScreenController extends GetxController {
  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

  RxString email = "".obs;
  RxBool loading = false.obs;

  /// EMAIL VALIDATION
  bool get isValidEmail {
    final regex = RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w]{2,4}$');

    return regex.hasMatch(email.value.trim());
  }

  /// CONTINUE
  Future<void> continueStep() async {
    if (email.value.trim().isEmpty) {
      Get.snackbar(
        "Email Required",
        "Please enter your email address",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    if (!isValidEmail) {
      Get.snackbar(
        "Invalid Email",
        "Please enter a valid email address",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    try {
      loading.value = true;

      /// SAVE EMAIL IN REGISTER FLOW
      regController.email.value = email.value.trim();

      Get.snackbar(
        "Email Saved",
        "Email added successfully",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(.9),
        colorText: Colors.white,
      );

      /// NEXT SCREEN (PASSWORD)
      regController.nextStep();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong. Please try again.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
    } finally {
      loading.value = false;
    }
  }
}
