import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
import 'package:get/get.dart';

class RegisterPasswordScreenController extends GetxController {
  final RegisterScreenController regController =
      Get.find<RegisterScreenController>();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxString password = "".obs;
  RxString confirmPassword = "".obs;

  RxBool loading = false.obs;

  /// PASSWORD VALIDATION
  bool get isValidPassword => password.value.length >= 6;

  Future<void> createAccount() async {
    if (password.value.isEmpty || confirmPassword.value.isEmpty) {
      Get.snackbar(
        "Password Required",
        "Please enter your password",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    if (!isValidPassword) {
      Get.snackbar(
        "Weak Password",
        "Password must be at least 6 characters",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    if (password.value != confirmPassword.value) {
      Get.snackbar(
        "Password Mismatch",
        "Passwords do not match",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );

      return;
    }

    try {
      loading.value = true;

      final email = regController.email.value.trim();

      /// CREATE FIREBASE ACCOUNT
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: email,
            password: password.value,
          );

      /// SEND EMAIL VERIFICATION
      await userCredential.user?.sendEmailVerification();

      Get.snackbar(
        "Account Created",
        "Verification email sent successfully",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(.9),
        colorText: Colors.white,
      );

      /// NEXT SCREEN (VERIFY EMAIL)
      regController.nextStep();
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Registration Failed",
        e.message ?? "Unable to create account",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(.9),
        colorText: Colors.white,
      );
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
