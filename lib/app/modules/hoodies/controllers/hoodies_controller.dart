import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class HoodiesController extends GetxController {
  /// 🔥 PRODUCTS
  RxList<Map<String, dynamic>> hoodies = <Map<String, dynamic>>[].obs;


  /// 🔥 LOAD FROM FIREBASE
  Future<void> loadHoodies() async {
    try {
      final storage = FirebaseStorage.instance;

      final white = await storage.ref("hoodies/whiteh.png").getDownloadURL();
      final black = await storage.ref("hoodies/black.png").getDownloadURL();

      hoodies.value = [
        {
          "name": "White Hoodie",
          "price": 20,
          "image": white,
          "designImage": "assets/images/white_hoodie.png", // 🔥 PNG
          "tag": "",
        },
        {
          "name": "Premium Black Hoodie",
          "price": 25,
          "image": black,
          "designImage": "assets/images/black_hoodie.png", // 🔥 PNG
          "tag": "New",
        },
      ];
    } catch (e) {
      print("Hoodies Load Error: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadHoodies();
  }
}
