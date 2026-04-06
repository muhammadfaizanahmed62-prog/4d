import 'package:fourd_app/app/modules/register_address_screen/controllers/register_address_screen_controller.dart';
import 'package:fourd_app/app/modules/register_country_screen/controllers/register_country_screen_controller.dart';
import 'package:fourd_app/app/modules/register_email_screen/controllers/register_email_screen_controller.dart';
import 'package:fourd_app/app/modules/register_email_verify/controllers/register_email_verify_controller.dart';
import 'package:fourd_app/app/modules/register_name_screen/controllers/register_name_screen_controller.dart';
import 'package:fourd_app/app/modules/register_notification_screen/controllers/register_notification_screen_controller.dart';
import 'package:fourd_app/app/modules/register_password_screen/controllers/register_password_screen_controller.dart';
import 'package:get/get.dart';

import '../controllers/register_screen_controller.dart';

class RegisterScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterScreenController>(
      () => RegisterScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterNotificationScreenController>(
      () => RegisterNotificationScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterCountryScreenController>(
      () => RegisterCountryScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterNameScreenController>(
      () => RegisterNameScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterAddressScreenController>(
      () => RegisterAddressScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterEmailScreenController>(
      () => RegisterEmailScreenController(),
      fenix: true,
    );
    Get.lazyPut<RegisterEmailVerifyController>(
      () => RegisterEmailVerifyController(),
      fenix: true,
    );
    Get.lazyPut<RegisterPasswordScreenController>(
      () => RegisterPasswordScreenController(),
      fenix: true,
    );
  }
}
