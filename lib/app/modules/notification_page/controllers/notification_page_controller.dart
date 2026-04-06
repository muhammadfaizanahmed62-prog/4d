import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class NotificationPageController extends GetxController {
  RxList<Map<String, dynamic>> notifications = <Map<String, dynamic>>[].obs;

  void addNotification(String title, String body) {
    notifications.insert(0, {"title": title, "body": body, "time": "Just now"});
  }

  void loadNotifications() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    FirebaseFirestore.instance
        .collection("notifications")
        .doc(user.uid)
        .collection("user_notifications")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .listen((snapshot) {
          notifications.value = snapshot.docs.map((doc) {
            final data = doc.data();
            return {
              "id": doc.id,
              "title": data["title"],
              "body": data["body"],
              "isRead": data["isRead"],
            };
          }).toList();
        });
  }

  Future<void> markAllAsRead() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection("notifications")
        .doc(user.uid)
        .collection("user_notifications")
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.update({"isRead": true});
    }
  }

  void clearNotifications() {
    notifications.clear();
  }

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  @override
  void onReady() {
    super.onReady();
    markAllAsRead(); // 🔥 ADD THIS
  }
}
