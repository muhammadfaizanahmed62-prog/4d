import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class CategoriesPageController extends GetxController {

  RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[].obs;
  RxString comingType = "".obs;

  Future<void> loadCategories() async {
    try {
      final storage = FirebaseStorage.instance;

      final tshirt = await storage.ref("categories/tshirt2.png").getDownloadURL();
      final hoodie = await storage.ref("categories/hoodie2.png").getDownloadURL();
      final mug = await storage.ref("categories/mug2.png").getDownloadURL();

      categories.value = [
  {
    "title": "T-Shirts",
    "image": tshirt,
    "type": "tshirt",
  },
  {
    "title": "Hoodies",
    "image": hoodie,
    "type": "hoodie",
  },
  {
    "title": "Mugs",
    "image": mug,
    "type": "mug",
  },
];
    } catch (e) {
      print("Categories Load Error: $e");
    }
  }

  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  void onInit() {
    super.onInit();
    loadCategories();
    /// 🔥 RECEIVE TYPE FROM WISHLIST
  if (Get.arguments != null) {
    comingType.value = Get.arguments["type"] ?? "";
  }
  }
}