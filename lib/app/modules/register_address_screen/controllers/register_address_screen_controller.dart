import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:get/get.dart';

class RegisterAddressScreenController extends GetxController {
  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

  RxString street = "".obs;
  RxString apartment = "".obs;
  RxString city = "".obs;
  RxString state = "".obs;
  RxString zip = "".obs;

  RxBool loading = false.obs;

  /// CONTINUE BUTTON
  Future<void> continueStep() async {
    if (street.value.trim().isEmpty ||
        city.value.trim().isEmpty ||
        state.value.trim().isEmpty ||
        zip.value.trim().isEmpty) {
      Get.snackbar(
        "Incomplete Address",
        "Please fill all required address fields",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    try {
      loading.value = true;

      /// SAVE IN REGISTER FLOW
      regController.street.value = street.value.trim();
      regController.apartment.value = apartment.value.trim();
      regController.city.value = city.value.trim();
      regController.state.value = state.value.trim();
      regController.zip.value = zip.value.trim();

      Get.snackbar(
        "Address Saved",
        "Your address has been added",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(.9),
        colorText: Colors.white,
      );

      regController.nextStep();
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
