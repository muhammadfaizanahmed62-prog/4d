import 'package:get/get.dart';

import '../controllers/register_country_screen_controller.dart';

class RegisterCountryScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterCountryScreenController>(
      () => RegisterCountryScreenController(),
      fenix: true,
    );
  }
}
