import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class ShirtsController extends GetxController {

  /// 🔥 PRODUCTS
  RxList<Map<String, dynamic>> shirts = <Map<String, dynamic>>[].obs;

  /// 🔥 LOAD IMAGES FROM FIREBASE
  Future<void> loadShirts() async {
    try {
      final storage = FirebaseStorage.instance;

      final white = await storage.ref("shirts/white.png").getDownloadURL();
      final black = await storage.ref("shirts/tblack.png").getDownloadURL();

      shirts.value = [
  {
    "name": "T-Shirt Basic",
    "price": 15,
    "image": white, // preview (with bg)
    "designImage": "assets/images/transshirt.png", // 🔥 PNG
    "tag": "",
  },
  {
    "name": "Classic Black T-Shirt",
    "price": 15,
    "image": black,
    "designImage": "assets/images/black_tshirt.png", // 🔥 PNG
    "tag": "Best Seller",
  },
];
    } catch (e) {
      print("Shirts Load Error: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadShirts();
  }
}