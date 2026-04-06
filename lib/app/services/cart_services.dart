import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<void> addToCart(Map<String, dynamic> data) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final cartRef = _firestore
        .collection("users")
        .doc(user.uid)
        .collection("cart");

    /// 🔥 CHECK IF SAME PRODUCT EXISTS
    final existing = await cartRef
        .where("name", isEqualTo: data["name"])
        .get();

    if (existing.docs.isNotEmpty) {
      final doc = existing.docs.first;

      await cartRef.doc(doc.id).update({
        "quantity": (doc["quantity"] ?? 1) + 1,
      });
    } else {
      await cartRef.add({
        ...data,
        "quantity": 1,
        "createdAt": FieldValue.serverTimestamp(),
      });
    }
  }
}