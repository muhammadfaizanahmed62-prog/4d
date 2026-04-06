import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fourd_app/app/modules/notification_page/controllers/notification_page_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// INIT
  static Future<void> init() async {
    await _requestPermission();
    await _initLocalNotifications();
    _setupFCM();
  }

  /// PERMISSION
  static Future<void> _requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  static Future<void> saveNotification(RemoteMessage message) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await FirebaseFirestore.instance
        .collection("notifications")
        .doc(user.uid)
        .collection("user_notifications")
        .add({
          "title": message.notification?.title ?? "",
          "body": message.notification?.body ?? "",
          "isRead": false,
          "createdAt": FieldValue.serverTimestamp(),
        });
  }

  /// LOCAL NOTIFICATION INIT
  static Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const InitializationSettings settings = InitializationSettings(
      android: android,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (payload) {
        Get.toNamed(Routes.NOTIFICATION_PAGE);
      },
    );
  }

  /// FCM LISTENERS
  static void _setupFCM() {
    /// 🔥 FOREGROUND
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showNotification(message);

      saveNotification(message);

      /// 👉 SAFE CONTROLLER ACCESS
      if (Get.isRegistered<NotificationPageController>()) {
        final controller = Get.find<NotificationPageController>();

        controller.addNotification(
          message.notification?.title ?? "New Notification",
          message.notification?.body ?? "",
        );
      }
    });

    /// 🔥 BACKGROUND CLICK
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      Get.toNamed(Routes.NOTIFICATION_PAGE);
    });

    /// 🔥 APP TERMINATED CLICK
    _messaging.getInitialMessage().then((message) {
      if (message != null) {
        Get.toNamed(Routes.NOTIFICATION_PAGE);
      }
    });
  }

  /// SHOW LOCAL NOTIFICATION
  static Future<void> _showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? "New Notification",
      message.notification?.body ?? "",
      details,
    );
  }

  /// GET TOKEN
  static Future<String?> getToken() async {
    return await _messaging.getToken();
  }
}
