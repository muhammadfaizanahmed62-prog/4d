import 'package:get/get.dart';

import '../controllers/register_email_screen_controller.dart';

class RegisterEmailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterEmailScreenController>(
      () => RegisterEmailScreenController(),
      fenix: true,
    );
  }
}
