import 'package:get/get.dart';

import '../controllers/register_password_screen_controller.dart';

class RegisterPasswordScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterPasswordScreenController>(
      () => RegisterPasswordScreenController(),
    );
  }
}
