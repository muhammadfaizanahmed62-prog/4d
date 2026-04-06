import 'package:get/get.dart';

import '../controllers/register_notification_screen_controller.dart';

class RegisterNotificationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterNotificationScreenController>(
      () => RegisterNotificationScreenController(),
      fenix: true,
    );
  }
}
