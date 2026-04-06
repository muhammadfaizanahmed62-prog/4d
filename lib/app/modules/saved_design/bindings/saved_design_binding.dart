import 'package:fourd_app/app/modules/nav_home_main/controllers/nav_home_main_controller.dart';
import 'package:get/get.dart';

import '../controllers/saved_design_controller.dart';

class SavedDesignBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedDesignController>(() => SavedDesignController());
    Get.lazyPut<NavHomeMainController>(
      () => NavHomeMainController(),
      fenix: true,
    );
  }
}
