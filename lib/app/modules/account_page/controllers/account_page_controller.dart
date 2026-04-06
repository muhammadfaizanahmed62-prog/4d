import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class AccountPageController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final MainHomeController mainController = Get.find();

  RxString userName = "".obs;
  RxString userEmail = "".obs;
  RxString userImage = "".obs;
  RxBool isLoggedIn = false.obs;
  RxString provider = "".obs;
  RxString googlePhotoUrl = "".obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  // pick image
  Future<void> pickImage() async {
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (pickedImage == null) return;

    final CroppedFile? cropped = await ImageCropper().cropImage(
      sourcePath: pickedImage.path,
      compressQuality: 90,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: const Color(0xff0B1026),
          toolbarWidgetColor: const Color(0xff4A5BFF),
          lockAspectRatio: false,
        ),
      ],
    );

    if (cropped == null) return;

    final directory = await getApplicationDocumentsDirectory();

    final newPath =
        "${directory.path}/profile_${DateTime.now().millisecondsSinceEpoch}.png";

    final File newImage = await File(cropped.path).copy(newPath);

    /// SAVE IN HIVE
    final box = await Hive.openBox("profile");
    await box.put("imagePath", newImage.path);

    /// UPDATE LOCAL UI
    userImage.value = newImage.path;

    /// UPDATE GLOBAL APPBAR
    mainController.updateUserImage(newImage.path);
  }

  /// load saved image
  Future<void> loadImage() async {
    final box = await Hive.openBox("profile");

    final path = box.get("imagePath");

    if (path != null) {
      userImage.value = path;
    }
  }

  void openEditProfile() {
    Get.toNamed(Routes.EDIT_PROFILE_PAGE);
  }

  Future<void> logout() async {
    try {
      /// Firebase logout
      await _auth.signOut();

      /// clear local profile image (Hive)
      final box = await Hive.openBox("profile");
      await box.clear();

      /// reset local UI state
      userImage.value = "";
      userName.value = "";
      userEmail.value = "";

      /// reset AppBar image
      mainController.updateUserImage("");

      /// refresh account state
      isLoggedIn.value = false;

      /// go back to home dashboard
      Get.offAllNamed(Routes.MAIN_HOME);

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
                color: const Color(0xff4A5BFF).withOpacity(.4),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ],
          ),

          child: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.white, size: 26),

              SizedBox(width: 12),

              Expanded(
                child: Text(
                  "Logged out successfully",
                  style: TextStyle(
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
    } catch (e) {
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
                color: Colors.red.withOpacity(.4),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ],
          ),

          child: Row(
            children: const [
              Icon(Icons.error_outline, color: Colors.white, size: 26),

              SizedBox(width: 12),

              Expanded(
                child: Text(
                  "Logout failed. Please try again.",
                  style: TextStyle(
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
  }

  /// FETCH USER DATA
  Future<void> loadUser() async {
    final user = _auth.currentUser;

    if (user == null) return;

    try {
      final doc = await _firestore.collection("users").doc(user.uid).get();

      if (doc.exists) {
        final data = doc.data();

        userName.value = data?["fullName"] ?? "";
        userEmail.value = data?["email"] ?? "";

        provider.value = data?["provider"] ?? "email";

        googlePhotoUrl.value = data?["photoUrl"] ?? "";
      }
    } catch (e) {
      print("User Fetch Error: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    final user = _auth.currentUser;

    if (user != null) {
      isLoggedIn.value = true;
      loadUser();
      loadImage();
    } else {
      isLoggedIn.value = false;
    }
  }
}
