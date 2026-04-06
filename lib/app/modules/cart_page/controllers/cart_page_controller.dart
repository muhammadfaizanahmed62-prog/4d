import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CartPageController extends GetxController {
  /// ADDRESS
  RxString address = "".obs;

  /// PRODUCT
  RxMap<String, dynamic> product = <String, dynamic>{}.obs;

  /// CUSTOM IMAGE
  RxString editedImage = "".obs;

  /// LOGO UPLOAD
  RxString uploadedLogo = "".obs;

  /// OPTIONS
  RxString font = "".obs;
  RxString placement = "".obs;
  RxBool fullPrint = false.obs;

  /// PRICE
  double shipping = 5;
  RxString paymentMethod = "cod".obs; // default COD

  RxList<File> uploadedImages = <File>[].obs;

  Future<void> pickImages() async {
  if (uploadedImages.length >= 3) {
    Get.snackbar("Limit Reached", "Maximum 3 images allowed");
    return;
  }

  final pickedFiles = await _picker.pickMultiImage();

  if (pickedFiles.isNotEmpty) {
    for (var img in pickedFiles) {
      if (uploadedImages.length >= 3) break;

      uploadedImages.add(File(img.path));
    }
  }
}

void removeImage(int index) {
  uploadedImages.removeAt(index);
}

final ImagePicker _picker = ImagePicker();

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  Future<void> fetchAddress() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .get();

    final data = doc.data();

    if (data == null || data["address"] == null) {
      address.value = "";
      return;
    }

    final addr = data["address"];

    address.value = [
      addr["street"],
      addr["apartment"],
      addr["city"],
      addr["state"],
      addr["postalCode"],
    ].where((e) => e != null && e.toString().trim().isNotEmpty).join(", ");
  }

  double get subtotal {
    double price = (product["price"] ?? 0).toDouble();
    int qty = product["quantity"] ?? 1;

    return (price * qty) + shipping;
  }

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;

    if (args != null) {
      /// 🔥 FULL DATA LOAD
      product.value = Map<String, dynamic>.from(args);

      /// 🔥 SAFE DEFAULTS
      product["quantity"] ??= 1;

      /// 🔥 SNAPSHOT IMAGE
      editedImage.value = args["designImage"] ?? "";
    }

    /// 🔥 ADDRESS LOAD
    fetchAddress();
  }
}
