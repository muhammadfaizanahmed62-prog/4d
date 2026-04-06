import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class CartListController extends GetxController {
  RxList<Map<String, dynamic>> cartItems = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    listenCart();
  }

  void listenCart() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("cart")
        .snapshots()
        .listen((snapshot) {
          cartItems.value = snapshot.docs.map((doc) {
            return {
              "id": doc.id,
              ...doc.data(),
            };
          }).toList();
        });
  }

  Future<void> updateQuantity(String id, int qty) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (qty <= 0) {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("cart")
          .doc(id)
          .delete();
    } else {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("cart")
          .doc(id)
          .update({"quantity": qty});
    }
  }
}