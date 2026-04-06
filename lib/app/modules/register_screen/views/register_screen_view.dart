import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/register_address_screen/views/register_address_screen_view.dart';
import 'package:fourd_app/app/modules/register_country_screen/views/register_country_screen_view.dart';
import 'package:fourd_app/app/modules/register_email_screen/views/register_email_screen_view.dart';
import 'package:fourd_app/app/modules/register_email_verify/views/register_email_verify_view.dart';
import 'package:fourd_app/app/modules/register_name_screen/views/register_name_screen_view.dart';
import 'package:fourd_app/app/modules/register_notification_screen/views/register_notification_screen_view.dart';
import 'package:fourd_app/app/modules/register_password_screen/views/register_password_screen_view.dart';

import 'package:get/get.dart';

import '../controllers/register_screen_controller.dart';

class RegisterScreenView extends GetView<RegisterScreenController> {
  const RegisterScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (controller.currentPage.value > 0) {
          controller.previousStep();
          return false;
        }
        Get.back();
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xff0B1026),

        body: SafeArea(
          child: PageView(
            controller: controller.pageController,
            physics: const NeverScrollableScrollPhysics(),

            children: [
              RegisterCountryScreenView(),
              RegisterNameScreenView(),
              RegisterAddressScreenView(),
              RegisterNotificationScreenView(),
              RegisterEmailScreenView(),
              RegisterPasswordScreenView(),
              RegisterEmailVerifyView(),
            ],
          ),
        ),
      ),
    );
  }
}
