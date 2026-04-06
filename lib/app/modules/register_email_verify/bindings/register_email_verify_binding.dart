import 'package:get/get.dart';

import '../controllers/register_email_verify_controller.dart';

class RegisterEmailVerifyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterEmailVerifyController>(
      () => RegisterEmailVerifyController(),
      fenix: true,
    );
  }
}
