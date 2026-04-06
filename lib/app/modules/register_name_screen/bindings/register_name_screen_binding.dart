import 'package:get/get.dart';

import '../controllers/register_name_screen_controller.dart';

class RegisterNameScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterNameScreenController>(
      () => RegisterNameScreenController(),
      fenix: true,
    );
  }
}
