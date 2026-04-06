// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fourd_app/app/modules/register_otp_screen/widgets/otp_continue_button.dart';
// import 'package:fourd_app/app/modules/register_otp_screen/widgets/otp_input_box.dart';
// import 'package:fourd_app/app/modules/register_otp_screen/widgets/otp_timer.dart';
// import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
// import 'package:get/get.dart';

// import '../controllers/register_otp_screen_controller.dart';

// class RegisterOtpScreenView extends GetView<RegisterOtpScreenController> {
//   RegisterOtpScreenView({super.key});

//   final RegisterScreenController regController =
//       Get.find<RegisterScreenController>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xff0B1026),

//       body: SafeArea(
//         child: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),

//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 28.w),

//             child: Column(
//               children: [
//                 SizedBox(height: 10.h),

//                 /// BACK
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: GestureDetector(
//                     onTap: regController.previousStep,
//                     child: Container(
//                       width: 40.w,
//                       height: 40.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(.06),
//                       ),
//                       child: Icon(
//                         Icons.arrow_back_ios_new,
//                         color: Colors.white,
//                         size: 18.sp,
//                       ),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 40.h),

//                 /// ICON
//                 Container(
//                   width: 90.w,
//                   height: 90.w,
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Color(0xffF6E2B3),
//                   ),
//                   child: Icon(Icons.phone, size: 40.sp, color: Colors.orange),
//                 ),

//                 SizedBox(height: 30.h),

//                 /// TITLE
//                 Text(
//                   "Verify your phone",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 28.sp,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 SizedBox(height: 10.h),

//                 /// SUBTITLE
//                 Text(
//                   "Enter the 6 digit code sent to your phone to continue ordering custom clothing.",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.white60, fontSize: 14.sp),
//                 ),

//                 SizedBox(height: 40.h),

//                 /// OTP FIELD
//                 otpInputBox(controller.otpController),

//                 SizedBox(height: 20.h),

//                 /// TIMER
//                 const OtpTimer(),

//                 SizedBox(height: 80.h),

//                 /// CONTINUE
//                 otpContinueButton(controller.verifyOtp),

//                 SizedBox(height: 30.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
