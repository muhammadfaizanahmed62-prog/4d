import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class RegisterEmailVerifyController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

  RxBool loading = false.obs;

  Future<void> checkVerification() async {
    try {
      loading.value = true;

      User? user = _auth.currentUser;

      if (user == null) {
        Get.snackbar(
          "Session Expired",
          "Please login again",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(.9),
          colorText: Colors.white,
        );

        return;
      }

      /// refresh firebase user
      await user.reload();
      user = _auth.currentUser;

      if (user != null && user.emailVerified) {
        /// SAVE COMPLETE USER PROFILE
        await _firestore.collection("users").doc(user.uid).set({
          "uid": user.uid,
          "email": user.email,
          "emailVerified": true,

          /// COUNTRY
          "countryName": regController.countryName.value,
          "countryCode": regController.countryCode.value,
          "countryFlag": regController.countryFlag.value,

          /// NAME
          "fullName": regController.fullName.value,

          /// ADDRESS
          "address": {
            "street": regController.street.value,
            "apartment": regController.apartment.value,
            "city": regController.city.value,
            "state": regController.state.value,
            "postalCode": regController.zip.value,
          },

          /// NOTIFICATIONS
          "notificationsEnabled": regController.notificationsEnabled.value,
          "fcmToken": regController.fcmToken.value,

          /// TIMESTAMP
          "createdAt": FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        Get.snackbar(
          "Email Verified",
          "Your account has been verified successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withOpacity(.9),
          colorText: Colors.white,
        );
        Get.delete<RegisterScreenController>();
        Get.offAllNamed(Routes.MAIN_HOME);
      } else {
        Get.snackbar(
          "Not Verified",
          "Please verify your email first",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.orange.withOpacity(.9),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Verification check failed",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
    } finally {
      loading.value = false;
    }
  }

  Future<void> resendEmail() async {
    try {
      User? user = _auth.currentUser;

      if (user == null) return;

      await user.sendEmailVerification();

      Get.snackbar(
        "Email Sent",
        "Verification email sent again",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(.9),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to resend email",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
    }
  }
}
