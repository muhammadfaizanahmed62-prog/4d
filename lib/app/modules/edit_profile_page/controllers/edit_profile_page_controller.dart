import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/account_page/controllers/account_page_controller.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:get/get.dart';

class EditProfilePageController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// text controllers
  final nameController = TextEditingController();
  final streetController = TextEditingController();
  final apartmentController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();
  final MainHomeController mainController = Get.find();
  final AccountPageController accountController = Get.find();

  /// loading states
  RxBool loading = false.obs;
  RxBool pageLoading = true.obs;
  RxBool cancelLoading = false.obs;
  RxBool cancelLoadingArrow = false.obs;
  RxString provider = "".obs;

  /// track unsaved changes
  RxBool hasChanges = false.obs;

  /// original values
  Map<String, dynamic> originalData = {};

  /// -------------------------
  /// CHECK INTERNET
  /// -------------------------
  Future<bool> hasInternet() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  /// -------------------------
  /// FETCH PROFILE
  /// -------------------------
  Future<void> fetchProfile() async {
    try {
      pageLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      final doc = await _firestore.collection("users").doc(user.uid).get();

      final data = doc.data();

      if (data == null) return;

      originalData = data;

      nameController.text = data["fullName"] ?? "";
      streetController.text = data["address"]?["street"] ?? "";
      apartmentController.text = data["address"]?["apartment"] ?? "";
      cityController.text = data["address"]?["city"] ?? "";
      stateController.text = data["address"]?["state"] ?? "";
      zipController.text = data["address"]?["postalCode"] ?? "";

      provider.value = data["provider"] ?? "email";
      pageLoading.value = false;
    } catch (e) {
      pageLoading.value = false;
    }
  }

  /// -------------------------
  /// SAVE PROFILE
  /// -------------------------
  Future<void> saveProfile() async {
    if (!(await hasInternet())) {
      Get.dialog(_noInternetDialog());
      return;
    }
    if (provider.value == "google") {
      return;
    }

    try {
      loading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      await Future.delayed(const Duration(seconds: 2));

      await _firestore.collection("users").doc(user.uid).update({
        "fullName": nameController.text.trim(),

        "address": {
          "street": streetController.text.trim(),
          "apartment": apartmentController.text.trim(),
          "city": cityController.text.trim(),
          "state": stateController.text.trim(),
          "postalCode": zipController.text.trim(),
        },

        "updatedAt": FieldValue.serverTimestamp(),
      });
      mainController.updateUserName(nameController.text.trim());
      accountController.userName.value = nameController.text.trim();

      loading.value = false;
      hasChanges.value = false;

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
              colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
            ),

            boxShadow: [
              BoxShadow(
                color: const Color(0xff4A5BFF).withOpacity(.35),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ],
          ),

          child: Row(
            children: [
              const Icon(Icons.done_all, color: Colors.white, size: 26),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Profile updated",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),

                    SizedBox(height: 2),

                    Text(
                      "Your Changes have been saved",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } catch (e) {
      loading.value = false;
    }
  }

  /// -------------------------
  /// UNSAVED CHANGES CHECK
  /// -------------------------
  Future<bool> confirmExit() async {
    if (!hasChanges.value) return true;

    final result = await Get.dialog<bool>(_unsavedDialog());

    return result ?? false;
  }

  Future<void> goBackWithLoading() async {
    try {
      cancelLoading.value = true;

      await Future.delayed(const Duration(seconds: 2));

      cancelLoading.value = false;

      Get.back();
    } catch (_) {
      cancelLoading.value = false;
      Get.back();
    }
  }

  Future<void> goBackWithLoadingArrow() async {
    try {
      cancelLoadingArrow.value = true;

      await Future.delayed(const Duration(seconds: 2));

      cancelLoadingArrow.value = false;

      Get.back();
    } catch (_) {
      cancelLoadingArrow.value = false;
      Get.back();
    }
  }

  /// -------------------------
  /// DIALOGS
  /// -------------------------
  Widget _noInternetDialog() {
    return Dialog(
      backgroundColor: Colors.transparent,

      child: Container(
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          color: const Color(0xff141A3A),
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            /// ICON
            Container(
              width: 60,
              height: 60,

              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),

              child: const Icon(
                Icons.wifi_off_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),

            const SizedBox(height: 16),

            /// TITLE
            const Text(
              "No Internet Connection",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            /// MESSAGE
            const Text(
              "Please check your internet connection\nand try again.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 24),

            /// OK BUTTON
            GestureDetector(
              onTap: () => Get.back(),

              child: Container(
                width: double.infinity,
                height: 48,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),

                child: const Center(
                  child: Text(
                    "Try Again",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unsavedDialog() {
    return Dialog(
      backgroundColor: Colors.transparent,

      child: Container(
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          color: const Color(0xff141A3A),
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            /// ICON
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),

            const SizedBox(height: 16),

            /// TITLE
            const Text(
              "Unsaved Changes",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            /// MESSAGE
            const Text(
              "Changes are not saved.\nAre you sure you want to leave?",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 24),

            /// LEAVE BUTTON
            GestureDetector(
              onTap: () => Get.back(result: true),

              child: Container(
                width: double.infinity,
                height: 48,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),

                child: const Center(
                  child: Text(
                    "Leave Page",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// CANCEL BUTTON
            GestureDetector(
              onTap: () => Get.back(result: false),

              child: Container(
                width: double.infinity,
                height: 48,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24),
                ),

                child: const Center(
                  child: Text(
                    "Stay on Page",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// -------------------------
  /// INIT
  /// -------------------------
  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }
}
