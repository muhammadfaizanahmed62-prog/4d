import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressPageController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// controllers
  final streetController = TextEditingController();
  final apartmentController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();

  /// states
  RxBool loading = false.obs;
  RxBool pageLoading = true.obs;
  RxBool hasChanges = false.obs;
  RxBool cancelLoading = false.obs;
  RxBool cancelLoadingArrow = false.obs;

  Map<String, dynamic> originalData = {};

  /// -----------------------------
  /// INTERNET CHECK
  /// -----------------------------

  Future<bool> hasInternet() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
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

  /// -----------------------------
  /// FETCH ADDRESS
  /// -----------------------------

  Future<void> fetchAddress() async {
    try {
      pageLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      final doc = await _firestore.collection("users").doc(user.uid).get();

      final data = doc.data();

      if (data == null) return;

      originalData = data;

      streetController.text = data["address"]?["street"] ?? "";
      apartmentController.text = data["address"]?["apartment"] ?? "";
      cityController.text = data["address"]?["city"] ?? "";
      stateController.text = data["address"]?["state"] ?? "";
      zipController.text = data["address"]?["postalCode"] ?? "";

      pageLoading.value = false;
    } catch (e) {
      pageLoading.value = false;
    }
  }

  /// -----------------------------
  /// SAVE ADDRESS
  /// -----------------------------

  Future<void> saveAddress() async {
    if (!(await hasInternet())) {
      Get.dialog(_noInternetDialog());
      return;
    }

    try {
      loading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      await Future.delayed(const Duration(seconds: 2));

      await _firestore.collection("users").doc(user.uid).update({
        "address": {
          "street": streetController.text.trim(),
          "apartment": apartmentController.text.trim(),
          "city": cityController.text.trim(),
          "state": stateController.text.trim(),
          "postalCode": zipController.text.trim(),
        },

        "updatedAt": FieldValue.serverTimestamp(),
      });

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

  /// -----------------------------
  /// UNSAVED CHECK
  /// -----------------------------

  Future<bool> confirmExit() async {
    if (!hasChanges.value) return true;

    final result = await Get.dialog<bool>(_unsavedDialog());

    return result ?? false;
  }

  /// -----------------------------
  /// NO INTERNET DIALOG
  /// -----------------------------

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
            Container(
              width: 60,
              height: 60,

              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),

              child: const Icon(Icons.wifi_off, color: Colors.white, size: 30),
            ),

            const SizedBox(height: 16),

            const Text(
              "No Internet Connection",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Please check your internet\nconnection and try again.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => Get.back(),

              child: Container(
                height: 48,
                width: double.infinity,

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

  /// -----------------------------
  /// UNSAVED DIALOG
  /// -----------------------------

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

            const Text(
              "Unsaved Changes",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Changes are not saved.\nAre you sure you want to leave?",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => Get.back(result: true),

              child: Container(
                height: 48,
                width: double.infinity,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),

                child: const Center(
                  child: Text(
                    "Leave Page",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => Get.back(result: false),

              child: Container(
                height: 48,
                width: double.infinity,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24),
                ),

                child: const Center(
                  child: Text(
                    "Stay on Page",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onInit() {
    super.onInit();
    fetchAddress();
  }
}
