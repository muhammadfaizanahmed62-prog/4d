import 'package:get/get.dart';

import '../controllers/register_address_screen_controller.dart';

class RegisterAddressScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterAddressScreenController>(
      () => RegisterAddressScreenController(),
    );
  }
}
