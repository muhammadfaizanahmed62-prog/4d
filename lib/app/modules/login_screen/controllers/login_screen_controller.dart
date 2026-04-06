import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/services/auth_services.dart';
import 'package:get/get.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class LoginScreenController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AuthService _authService = AuthService();

  RxString email = "".obs;
  RxString password = "".obs;

  RxBool isPasswordHidden = true.obs;
  RxBool rememberMe = false.obs;

  RxBool loading = false.obs;
  RxBool loadingTwo = false.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRemember() {
    rememberMe.value = !rememberMe.value;
  }

  /// INTERNET CHECK
  Future<bool> hasInternet() async {
    final connectivity = await Connectivity().checkConnectivity();
    return !connectivity.contains(ConnectivityResult.none);
  }

  /// BEAUTIFUL SNACKBAR
  void showSnack({
    required String message,
    required IconData icon,
    required List<Color> colors,
  }) {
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

          gradient: LinearGradient(colors: colors),

          boxShadow: [
            BoxShadow(
              color: colors.first.withOpacity(.4),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),

        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 26),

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

  Future<void> loginWithGoogle() async {
    try {
      loading.value = true;

      final result = await _authService.signInWithGoogle();

      if (result != null) {
        showSnack(
          message: "Google login successful",
          icon: Icons.check_circle,
          colors: [const Color(0xff4A5BFF), const Color(0xff7A8BFF)],
        );

        await Get.find<MainHomeController>().saveFCMToken(); // 🔥 ADD THIS

        Get.offAllNamed(Routes.MAIN_HOME);

        Future.delayed(const Duration(milliseconds: 200), () {
          Get.find<MainHomeController>().loadUser();
        });

      }
    }
    /// FIREBASE AUTH ERRORS
    on FirebaseAuthException catch (e) {
      String message = "Google sign-in failed";

      /// EMAIL ALREADY EXISTS
      if (e.code == "account-exists-with-different-credential") {
        message =
            "You already created an account with this email.\nPlease login using email & password.";
      }

      showSnack(
        message: message,
        icon: Icons.warning_amber_rounded,
        colors: [const Color(0xffFFA726), const Color(0xffFFB74D)],
      );
    }
    /// OTHER ERRORS
    catch (e) {
      String message = "Google sign-in failed";

      if (e.toString().contains("no-internet")) {
        message = "No internet connection";
      }

      if (e.toString().contains("cancelled")) {
        message = "Google sign-in cancelled";
      }

      showSnack(
        message: message,
        icon: Icons.error_outline,
        colors: [const Color(0xffFF4B4B), const Color(0xffFF7A7A)],
      );
    } finally {
      loading.value = false;
    }
  }

  /// LOGIN FUNCTION
  Future<void> login() async {
    if (email.value.trim().isEmpty || password.value.isEmpty) {
      showSnack(
        message: "Please enter email and password",
        icon: Icons.warning_amber_rounded,
        colors: [const Color(0xffFFA726), const Color(0xffFFB74D)],
      );
      return;
    }

    /// INTERNET CHECK
    if (!(await hasInternet())) {
      showSnack(
        message: "No internet connection",
        icon: Icons.wifi_off,
        colors: [const Color(0xffFF4B4B), const Color(0xffFF7A7A)],
      );
      return;
    }

    try {
      loadingTwo.value = true;

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.value.trim(),
        password: password.value,
      );

      if (userCredential.user != null) {
        showSnack(
          message: "Login Successful , Welcome back",
          icon: Icons.check_circle,
          colors: [const Color(0xff4A5BFF), const Color(0xff7A8BFF)],
        );

        await Get.find<MainHomeController>().saveFCMToken();
        Get.offAllNamed(Routes.MAIN_HOME);

        Future.delayed(const Duration(milliseconds: 200), () {
          Get.find<MainHomeController>().loadUser();
        });
      }
    }
    /// FIREBASE ERRORS
    on FirebaseAuthException catch (e) {
      String message = "Login failed";

      switch (e.code) {
        case "user-not-found":
          message = "No account found with this email";
          break;

        case "wrong-password":
          message = "Incorrect password";
          break;

        case "invalid-email":
          message = "Invalid email address";
          break;

        case "user-disabled":
          message = "This account has been disabled";
          break;

        case "too-many-requests":
          message = "Too many attempts. Try again later";
          break;

        case "network-request-failed":
          message = "Network error. Check your internet";
          break;

        case "invalid-credential":
          message = "Invalid email or password";
          break;

        default:
          message = "Authentication failed";
      }

      showSnack(
        message: message,
        icon: Icons.error_outline,
        colors: [const Color(0xffFF4B4B), const Color(0xffFF7A7A)],
      );
    } catch (e) {
      showSnack(
        message: "Something went wrong",
        icon: Icons.error_outline,
        colors: [const Color(0xffFF4B4B), const Color(0xffFF7A7A)],
      );
    } finally {
      loadingTwo.value = false;
    }
  }
}
