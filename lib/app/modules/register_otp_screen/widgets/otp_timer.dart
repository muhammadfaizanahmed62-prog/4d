// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/register_otp_screen_controller.dart';

// class OtpTimer extends GetView<RegisterOtpScreenController> {
//   const OtpTimer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       if (controller.canResend.value) {
//         return GestureDetector(
//           onTap: controller.resendCode,
//           child: const Text(
//             "Resend Code",
//             style: TextStyle(color: Colors.blueAccent),
//           ),
//         );
//       }

//       return Text(
//         "Resend in ${controller.seconds.value}s",
//         style: const TextStyle(color: Colors.white60),
//       );
//     });
//   }
// }
