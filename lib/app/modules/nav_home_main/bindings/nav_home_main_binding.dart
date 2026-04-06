import 'package:get/get.dart';

import '../controllers/nav_home_main_controller.dart';

class NavHomeMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavHomeMainController>(() => NavHomeMainController());
  }
}
