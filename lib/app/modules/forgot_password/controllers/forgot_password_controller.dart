import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:fourd_app/app/services/auth_services.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();

  final AuthService _authService = AuthService();

  RxBool loading = false.obs;

  RxInt resendSeconds = 30.obs;

  Timer? timer;

  void startTimer() {
    resendSeconds.value = 30;

    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (resendSeconds.value == 0) {
        t.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  Future<void> sendResetEmail() async {
    final email = emailController.text.trim();

    /// VALIDATION
    if (email.isEmpty) {
      showSnack("Please enter your email");
      return;
    }

    if (!GetUtils.isEmail(email)) {
      showSnack("Enter a valid email address");
      return;
    }

    try {
      loading.value = true;

      await _authService.sendPasswordReset(email);
    } catch (e) {
      loading.value = false;

      if (e == "google-account") {
        showSnack(
          "This account uses Google sign-in. Please login with Google.",
        );

        return;
      }

      if (e == "no-internet") {
        showSnack("No internet connection");

        return;
      }
    }

    loading.value = false;

    /// SUCCESS SCREEN
    Get.toNamed(Routes.FORGOT_PASSWORD_SENT, arguments: email);
  }

  void showSnack(String message) {
    Get.rawSnackbar(
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.transparent,
      margin: const EdgeInsets.all(12),
      borderRadius: 16,
      duration: const Duration(seconds: 2),

      messageText: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),

          gradient: const LinearGradient(
            colors: [Color(0xffFF4B4B), Color(0xffFF7A7A)],
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(.35),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),

        child: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 26),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> resendEmail(String email) async {
    if (resendSeconds.value > 0) return;

    await _authService.sendPasswordReset(email);

    startTimer();

    Get.snackbar("Email Sent", "Password reset email sent again");
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
