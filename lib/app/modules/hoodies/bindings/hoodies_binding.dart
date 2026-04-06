import 'package:get/get.dart';

import '../controllers/hoodies_controller.dart';

class HoodiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HoodiesController>(
      () => HoodiesController(),
    );
  }
}
