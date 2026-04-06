import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:get/get.dart';

class RegisterNameScreenController extends GetxController {
  final RegisterScreenController registerController =
      Get.find<RegisterScreenController>();

  RxString fullName = "".obs;
  RxBool loading = false.obs;

  void setName(String value) {
    fullName.value = value;
  }

  /// CONTINUE BUTTON
  Future<void> continueStep() async {
    if (fullName.value.trim().isEmpty) {
      Get.snackbar(
        "Name Required",
        "Please enter your full name",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    try {
      loading.value = true;

      /// SAVE IN REGISTER FLOW
      registerController.fullName.value = fullName.value.trim();

      Get.snackbar(
        "Name Saved",
        fullName.value,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(.9),
        colorText: Colors.white,
      );

      registerController.nextStep();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
    } finally {
      loading.value = false;
    }
  }
}
