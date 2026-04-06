import 'dart:async';

import 'package:app_settings/app_settings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/modules/main_home/widgets/auth_required_dialog.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/notification_permission_dialog.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class MainHomeController extends GetxController with WidgetsBindingObserver {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  /// login state (Firebase se ayega baad me)
  RxBool isLoggedIn = false.obs;
  RxInt currentIndex = 0.obs;
  bool notificationDialogShown = false;
  RxBool notificationsEnabled = false.obs;
  RxString googlePhotoUrl = "".obs;
  RxString selectedProductName = "".obs;

  StreamSubscription? _connectivitySubscription;

  RxBool isOffline = false.obs;

  Future<bool> requireAuth() async {
  if (isLoggedIn.value) return true;

  Get.dialog(AuthRequiredDialog(), barrierDismissible: true);
  return false;
}

  Future<void> changeTab(int index) async {
    final customizerController = Get.find<CustomizerPageController>();

    /// 🔥 CHECK: agar user customizer par hai (index 3)
    if (currentIndex.value == 3 &&
        customizerController.selectedShirt.value.isNotEmpty) {
      final shouldLeave = await customizerController.confirmExit();

      if (!shouldLeave) return;

      customizerController.resetCustomizer();
    }

    currentIndex.value = index;
  }

  Future<void> loadNotificationPreference() async {
    final box = await Hive.openBox("settings");

    bool enabled = box.get("notificationsEnabled", defaultValue: false);

    notificationsEnabled.value = enabled;
  }

  Future<void> saveNotificationPreference(bool value) async {
    final box = await Hive.openBox("settings");

    await box.put("notificationsEnabled", value);

    notificationsEnabled.value = value;
  }

  /// START NETWORK LISTENER
  void startNetworkListener() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      result,
    ) {
      final offline = result.contains(ConnectivityResult.none);

      if (offline) {
        if (!isOffline.value) {
          isOffline.value = true;
          Get.dialog(_noInternetDialog(), barrierDismissible: false);
        }
      } else {
        if (isOffline.value) {
          isOffline.value = false;

          if (Get.isDialogOpen ?? false) {
            Get.back();
          }
        }
      }
    });
  }

  Future<void> askNotificationPermission() async {
    print("Permission check running");
    try {
      final messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.getNotificationSettings();

      /// agar abhi tak permission nahi poochi
      if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
        settings = await messaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );

        debugPrint("Notification permission: ${settings.authorizationStatus}");
      }
    } catch (e) {
      debugPrint("Permission error: $e");
    }
  }

  /// BEAUTIFUL NO INTERNET DIALOG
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
              width: 70,
              height: 70,

              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),

              child: const Icon(
                Icons.wifi_off_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              "No Internet Connection",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Please check your internet connection.\nWaiting for network...",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 18),

            const CircularProgressIndicator(color: Color(0xff4A5BFF)),
          ],
        ),
      ),
    );
  }

  RxString userName = "Welcome".obs;

  RxInt notificationCount = 0.obs;

  RxString userImage = "".obs;

  bool get hasUserImage => userImage.value.isNotEmpty;

  /// FETCH USER DATA
  /// FETCH USER DATA
  Future<void> loadUser() async {
    final user = _auth.currentUser;

    if (user == null) {
      isLoggedIn.value = false;
      userName.value = "Welcome User!";
      googlePhotoUrl.value = "";
      return;
    }

    try {
      isLoggedIn.value = true;

      final doc = await _firestore.collection("users").doc(user.uid).get();

      if (doc.exists) {
        final data = doc.data();

        /// NAME
        final name = data?["fullName"] ?? user.displayName ?? "User";

        userName.value = "Welcome $name";

        /// GOOGLE IMAGE
        googlePhotoUrl.value = data?["photoUrl"] ?? user.photoURL ?? "";
      } else {
        /// fallback if firestore doc missing

        userName.value = "Welcome ${user.displayName ?? "User"}";

        googlePhotoUrl.value = user.photoURL ?? "";
      }
    } catch (e) {
      userName.value = "Welcome";
    }
  }

  Future<void> syncGoogleProfile() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      /// reload Firebase user data
      await user.reload();

      final updatedUser = FirebaseAuth.instance.currentUser;

      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      if (!doc.exists) return;

      final data = doc.data();

      if (data?["provider"] != "google") return;

      final googleName = updatedUser?.displayName ?? "";
      final googlePhoto = updatedUser?.photoURL ?? "";

      /// check if changed
      if (data?["fullName"] != googleName || data?["photoUrl"] != googlePhoto) {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .update({
              "fullName": googleName,
              "photoUrl": googlePhoto,
              "updatedAt": FieldValue.serverTimestamp(),
            });
      }
    } catch (e) {
      debugPrint("Google Sync Error: $e");
    }
  }

  Future<void> saveFCMToken() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final token = await FirebaseMessaging.instance.getToken();

      if (token != null) {
        await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
          "fcmToken": token,
        }, SetOptions(merge: true));

        print("FCM Token Saved: $token");
      }
    } catch (e) {
      print("FCM Token Error: $e");
    }
  }

  void listenUnreadNotifications() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    FirebaseFirestore.instance
        .collection("notifications")
        .doc(user.uid)
        .collection("user_notifications")
        .where("isRead", isEqualTo: false)
        .snapshots()
        .listen((snapshot) {
          notificationCount.value = snapshot.docs.length;
        });
  }

  void openDrawer() {
    scaffoldKey.currentState?.openDrawer();
  }

  void onNotificationTap() {
    Get.toNamed(Routes.NOTIFICATION_PAGE);
  }

  void onProfileTap() {
    if (!isLoggedIn.value) {
      Get.dialog(AuthRequiredDialog(), barrierDismissible: true);
    } else {
      changeTab(4); // Account tab
    }
  }

  /// update image (Account screen se call hoga)
  void updateUserImage(String path) async {
    userImage.value = path;

    final box = await Hive.openBox("profile");

    await box.put("imagePath", path);
  }

  /// load saved image
  Future<void> loadUserImage() async {
    final box = await Hive.openBox("profile");

    final path = box.get("imagePath");

    if (path != null) {
      userImage.value = path;
    }
  }

  void updateUserName(String name) {
    userName.value = "Welcome $name";
  }

  Future<void> toggleNotifications(bool value) async {
    if (value) {
      /// force dialog open
      await showNotificationDialog(force: true);
    } else {
      await AppSettings.openAppSettings(type: AppSettingsType.notification);
    }
  }

  Future<void> checkSystemNotificationPermission() async {
    final settings = await FirebaseMessaging.instance.getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      notificationsEnabled.value = true;
    } else {
      notificationsEnabled.value = false;
    }

    await saveNotificationPreference(notificationsEnabled.value);
  }

  void listenNotifications() {
    FirebaseMessaging.onMessage.listen((event) {
      notificationCount.value++;
    });
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);

    /// start network detection
    startNetworkListener();
    loadUserImage();
    loadNotificationPreference();
    saveFCMToken();
    listenNotifications();
    listenUnreadNotifications();

    syncGoogleProfile();

    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        loadUser();
      } else {
        userName.value = "Welcome Back!";
        isLoggedIn.value = false;
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkSystemNotificationPermission();
      syncGoogleProfile();
    }
  }

  Future<void> showNotificationDialog({bool force = false}) async {
    if (notificationDialogShown && !force) return;

    notificationDialogShown = true;

    final messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      await saveNotificationPreference(true);

      notificationsEnabled.value = true;

      return;
    }

    Get.dialog(
      NotificationPermissionDialog(
        onEnable: () async {
          Get.back();

          NotificationSettings newSettings = await messaging.requestPermission(
            alert: true,
            badge: true,
            sound: true,
          );

          if (newSettings.authorizationStatus ==
                  AuthorizationStatus.authorized ||
              newSettings.authorizationStatus ==
                  AuthorizationStatus.provisional) {
            await saveNotificationPreference(true);

            notificationsEnabled.value = true;
          }
        },
      ),
      barrierDismissible: false,
    );
  }

  Future<void> syncNotificationToggle() async {
    final messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      notificationsEnabled.value = true;
    } else {
      notificationsEnabled.value = false;
    }
  }

  @override
  void onReady() {
    super.onReady();

    if (Get.arguments != null &&
      Get.arguments["openCustomizer"] == true) {

    final data = Get.arguments["designData"];
    final docId = Get.arguments["docId"];

    /// 🔥 STEP 1: switch tab
    currentIndex.value = 3;

    /// 🔥 STEP 2: SAFE LOAD (NO DELAY BUG)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Get.find<CustomizerPageController>();

      controller.resetCustomizer(); // 👈 IMPORTANT
      controller.loadDesignFromJson(data, docId);
    });
  }

    Future.delayed(const Duration(milliseconds: 400), () {
      /// Only logged-in users
      if (FirebaseAuth.instance.currentUser != null) {
        showNotificationDialog();
      }
    });
  }

  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    super.onClose();
  }

  void increment() => count.value++;
}
