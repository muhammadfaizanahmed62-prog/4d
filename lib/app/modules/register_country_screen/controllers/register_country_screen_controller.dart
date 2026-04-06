import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:get/get.dart';

class RegisterCountryScreenController extends GetxController {
  final RegisterScreenController registerController =
      Get.find<RegisterScreenController>();

  RxString countryName = "".obs;
  RxString countryCode = "".obs;
  RxString countryFlag = "".obs;

  RxBool loading = false.obs;

  void setCountry(String name, String code, String flag) {
    countryName.value = name;
    countryCode.value = code;
    countryFlag.value = flag;
  }

  /// CONTINUE BUTTON
  Future<void> continueStep() async {
    if (countryName.value.isEmpty) {
      Get.snackbar(
        "Country Required",
        "Please select your country",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    try {
      loading.value = true;

      /// SAVE IN REGISTER FLOW
      registerController.countryName.value = countryName.value;
      registerController.countryCode.value = countryCode.value;
      registerController.countryFlag.value = countryFlag.value;

      Get.snackbar(
        "Country Selected",
        countryName.value,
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
