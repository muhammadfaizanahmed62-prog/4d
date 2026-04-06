import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class MugsController extends GetxController {
  /// 🔥 PRODUCTS
  RxList<Map<String, dynamic>> mugs = <Map<String, dynamic>>[].obs;




  /// 🔥 LOAD FROM FIREBASE
  Future<void> loadMugs() async {
    try {
      final storage = FirebaseStorage.instance;

      final white = await storage.ref("mugs/mugg.png").getDownloadURL();
      final black = await storage.ref("mugs/blackmug.png").getDownloadURL();

      mugs.value = [
        {
          "name": "White Mug",
          "price": 10,
          "image": white,
          "designImage": "assets/images/white_mug.png", // 🔥 PNG
          "tag": "",
        },
        {
          "name": "Premium Black Mug",
          "price": 12,
          "image": black,
          "designImage": "assets/images/black_mug.png", // 🔥 PNG
          "tag": "New",
        },
      ];
    } catch (e) {
      print("Mugs Load Error: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadMugs();
  }
}
