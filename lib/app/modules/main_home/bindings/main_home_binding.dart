import 'package:fourd_app/app/modules/account_page/controllers/account_page_controller.dart';
import 'package:fourd_app/app/modules/cart_list/controllers/cart_list_controller.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:fourd_app/app/modules/categories_page/controllers/categories_page_controller.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/modules/hoodies/controllers/hoodies_controller.dart';
import 'package:fourd_app/app/modules/login_screen/controllers/login_screen_controller.dart';
import 'package:fourd_app/app/modules/mugs/controllers/mugs_controller.dart';
import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart';
import 'package:fourd_app/app/modules/shirts/controllers/shirts_controller.dart';
import 'package:get/get.dart';

import '../controllers/main_home_controller.dart';

class MainHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainHomeController>(() => MainHomeController(), fenix: true);
    Get.lazyPut<AccountPageController>(
      () => AccountPageController(),
      fenix: true,
    );
    Get.lazyPut<NavHomeMainController>(
      () => NavHomeMainController(),
      fenix: true,
    );
    Get.lazyPut<CategoriesPageController>(
      () => CategoriesPageController(),
      fenix: true,
    );
    Get.lazyPut<CartListController>(() => CartListController(), fenix: true);
    Get.lazyPut<CustomizerPageController>(
      () => CustomizerPageController(),
      fenix: true,
    );
    Get.lazyPut<LoginScreenController>(
      () => LoginScreenController(),
      fenix: true,
    );
    Get.lazyPut<ShirtsController>(() => ShirtsController(), fenix: true);
    Get.lazyPut<HoodiesController>(() => HoodiesController(), fenix: true);
    Get.lazyPut<MugsController>(() => MugsController(), fenix: true);
  }
}
