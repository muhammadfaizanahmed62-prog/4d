import 'package:get/get.dart';

import '../controllers/mugs_controller.dart';

class MugsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MugsController>(
      () => MugsController(),
    );
  }
}
