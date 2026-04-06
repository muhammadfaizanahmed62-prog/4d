import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WishlistService {
  static User _getUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");
    return user;
  }

  static CollectionReference get _ref {
    final user = _getUser();

    return FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("wishlist");
  }

  /// ➕ ADD
  static Future<void> addItem(Map<String, dynamic> data) async {
    await _ref.add({
      ...data,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// ❌ REMOVE
  static Future<void> removeItem(String name) async {
    final snapshot =
        await _ref.where("name", isEqualTo: name).get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  /// 📥 LOAD
  static Future<List<QueryDocumentSnapshot>> loadWishlist() async {
    final snapshot = await _ref.get();
    return snapshot.docs;
  }
}