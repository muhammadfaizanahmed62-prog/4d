import 'package:get/get.dart';

import '../controllers/shirts_controller.dart';

class ShirtsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShirtsController>(
      () => ShirtsController(),
    );
  }
}
