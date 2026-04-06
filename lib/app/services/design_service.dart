import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DesignService {
  /// 🔐 GET CURRENT USER
  static User _getUser() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    return user;
  }

  /// 📁 BASE COLLECTION REF
  static CollectionReference get _designsRef {
    final user = _getUser();

    return FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("designs");
  }

  /// 💾 SAVE NEW DESIGN
  static Future<String> saveDesign({
    required String name,
    required Map<String, dynamic> data,
    required bool isDraft,
  }) async {
    final docRef = await _designsRef.add({
      "name": name,
      "data": data,
      "isDraft": isDraft,
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  /// 🔁 UPDATE EXISTING DESIGN
  static Future<void> updateDesign({
    required String docId,
    required Map<String, dynamic> data,
    bool? isDraft,
  }) async {
    final updateData = {
      "data": data,
      "updatedAt": FieldValue.serverTimestamp(),
    };

    /// optional draft update
    if (isDraft != null) {
      updateData["isDraft"] = isDraft;
    }

    await _designsRef.doc(docId).update(updateData);
  }

  /// 📂 LOAD ALL DESIGNS
  static Future<List<QueryDocumentSnapshot>> loadDesigns() async {
    final snapshot = await _designsRef
        .orderBy("updatedAt", descending: true)
        .get();

    return snapshot.docs;
  }

  /// 📂 LOAD ONLY SAVED (NOT DRAFT)
  static Future<List<QueryDocumentSnapshot>> loadSavedDesigns() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return [];

    final snapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("designs")
        .where("isDraft", isEqualTo: false) // ✅ IMPORTANT
        .get();

         /// 🔥 DEBUG PRINT
  print("🔥 LOADED DESIGNS: ${snapshot.docs.length}");

    return snapshot.docs;
  }

  /// 📂 LOAD ONLY DRAFTS
  static Future<List<QueryDocumentSnapshot>> loadDraftDesigns() async {
    final snapshot = await _designsRef
        .where("isDraft", isEqualTo: true)
        .orderBy("updatedAt", descending: true)
        .get();

    return snapshot.docs;
  }

  /// 🗑 DELETE DESIGN
  static Future<void> deleteDesign(String docId) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("designs")
        .doc(docId)
        .delete();
  }
}
