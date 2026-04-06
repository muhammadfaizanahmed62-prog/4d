import 'package:fourd_app/app/services/wishlist_service.dart';
import 'package:get/get.dart';

class WishlistController extends GetxController {
  RxList<Map<String, dynamic>> wishlist = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadWishlist(); // 🔥 yahan se call hota hai
  }

  Future<void> removeItem(String name) async {
  wishlist.removeWhere((e) => e["name"] == name);
  await WishlistService.removeItem(name);
}

  Future<void> loadWishlist() async {
    final data = await WishlistService.loadWishlist();

    /// 🔥 YAHAN LAGANA HAI (IMPORTANT)
    wishlist.value = data.map((doc) {
      final d = doc.data() as Map<String, dynamic>;

      return {
        "name": d["name"] ?? "",
        "price": d["price"] ?? 0,
        "image": d["image"] ?? "",
        "type": d["type"] ?? "",
      };
    }).toList();
  }
}