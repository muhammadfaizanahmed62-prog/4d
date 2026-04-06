import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/services/wishlist_service.dart';
import 'package:get/get.dart';

class NavHomeMainController extends GetxController {
  RxBool isRefreshing = false.obs;
  RxString selectedProductName = "".obs;

  /// SEARCH
  RxString searchQuery = "".obs;
  RxString bannerImage = "".obs;

  RxInt selectedTab = 0.obs;
  late TabController tabController;
  int pendingTabIndex = 0;

  void initTabController(TickerProvider vsync) {
    tabController = TabController(
      length: 4,
      vsync: vsync,
      initialIndex: selectedTab.value,
    );
  }

  void changeTab(int index) {
    selectedTab.value = index;
    tabController.animateTo(index);
  }

  void onSearch(String value) {
    searchQuery.value = value;
    // future: API / filtering
  }

  Future<void> loadBanner() async {
    try {
      final storage = FirebaseStorage.instance;

      final url = await storage
          .ref("banner.png") // 👈 yahan path check karo
          .getDownloadURL();

      bannerImage.value = url;

      print("Banner URL: $url");
    } catch (e) {
      print("Banner Load Error: $e");
    }
  }

  Future<void> loadCategoriesImages() async {
    try {
      final storage = FirebaseStorage.instance;

      final tshirt = await storage
          .ref("categories/tshirt.png")
          .getDownloadURL();
      final hoodie = await storage
          .ref("categories/hoodie.png")
          .getDownloadURL();
      final mug = await storage.ref("categories/mug.png").getDownloadURL();

      categories[0]["image"] = tshirt;
      categories[1]["image"] = hoodie;
      categories[2]["image"] = mug;

      categories.refresh(); // ✅ IMPORTANT
    } catch (e) {
      print("Category Load Error: $e");
    }
  }

  Future<void> loadTopPicksImages() async {
    try {
      final storage = FirebaseStorage.instance;

      final img1 = await storage.ref("top/white.png").getDownloadURL();
      final img2 = await storage.ref("top/black.png").getDownloadURL();
      final img3 = await storage.ref("top/mugg.png").getDownloadURL();

      topPicks[0]["image"] = img1;
      topPicks[1]["image"] = img2;
      topPicks[2]["image"] = img3;

      topPicks.refresh(); // 🔥 IMPORTANT
    } catch (e) {
      print("Top Picks Error: $e");
    }
  }

  /// CATEGORIES
  RxList<Map<String, dynamic>> categories = [
    {"title": "T-Shirts", "type": "tshirt", "price": 15, "image": ""},
    {"title": "Hoodies", "type": "hoodie", "price": 20, "image": ""},
    {"title": "Mugs", "type": "mug", "price": 10, "image": ""},
  ].obs;

  /// TRENDING PRODUCTS (STATIC ABHI)
  final trending = [
    {"name": "White T-Shirt", "price": 15, "available": true},
    {"name": "Black T-Shirt", "price": 20, "available": true},
    {"name": "Blue Shirt", "price": 18, "available": false},
  ];

  /// TOP PICKS
  RxList<Map<String, dynamic>> topPicks = [
    {
      "name": "Classic White T-Shirt",
      "price": 15,
      "tag": "Best Seller",
      "type": "tshirt",
      "image": "",
      "designImage": "assets/images/transshirt.png",
    },
    {
      "name": "Premium Black Hoodie",
      "price": 20,
      "tag": "New",
      "type": "hoodie",
      "image": "",
      "designImage": "assets/images/black_hoodie.png",
    },
    {
      "name": "Custom Mug",
      "price": 10,
      "tag": "Hot",
      "type": "mug",
      "image": "",
      "designImage": "assets/images/white_mug.png",
    },
  ].obs;

  /// WISHLIST
  RxList<Map<String, dynamic>> wishlist = <Map<String, dynamic>>[].obs;

  Future<void> toggleWishlist(Map<String, dynamic> item) async {
    try {
      final exists = wishlist.any((e) => e["name"] == item["name"]);

      if (exists) {
        wishlist.removeWhere((e) => e["name"] == item["name"]);

        await WishlistService.removeItem(item["name"]);
      } else {
        wishlist.add(item);

        await WishlistService.addItem(item);
      }

      wishlist.refresh();
    } catch (e) {
      print("Wishlist Error: $e");
    }
  }

  Future<void> loadWishlist() async {
    try {
      final data = await WishlistService.loadWishlist();

      wishlist.value = data.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();
    } catch (e) {
      print("Load Wishlist Error: $e");
    }
  }

  /// REFRESH
  Future<void> refreshHome() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  void onInit() {
    super.onInit();
    loadBanner();
    loadCategoriesImages();
    loadTopPicksImages();
    loadWishlist();

    /// 🔥 HANDLE ARGUMENT
    if (Get.arguments != null) {
      selectedTab.value = Get.arguments["tabIndex"] ?? 0;
    }
  }
}
