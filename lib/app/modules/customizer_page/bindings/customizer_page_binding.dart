import 'package:get/get.dart';

import '../controllers/customizer_page_controller.dart';

class CustomizerPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomizerPageController>(
      () => CustomizerPageController(),
    );
    
  }
}
