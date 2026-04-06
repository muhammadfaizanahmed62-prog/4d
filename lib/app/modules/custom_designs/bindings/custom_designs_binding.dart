import 'package:get/get.dart';

import '../controllers/custom_designs_controller.dart';

class CustomDesignsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomDesignsController>(
      () => CustomDesignsController(),
    );
  }
}
