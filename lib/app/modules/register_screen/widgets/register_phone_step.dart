// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
// import 'package:fourd_app/app/modules/register_screen/widgets/register_country_picker.dart';
// import 'package:fourd_app/app/modules/register_screen/widgets/register_primary_button.dart';
// import 'package:fourd_app/app/routes/app_pages.dart';
// import 'package:get/get.dart';

// class RegisterPhoneStep extends GetView<RegisterScreenController> {
//   const RegisterPhoneStep({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),

//         child: ConstrainedBox(
//           constraints: BoxConstraints(
//             minHeight: MediaQuery.of(context).size.height,
//           ),

//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 28.w),

//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,

//               children: [
//                 SizedBox(height: 10.h),

//                 /// BACK BUTTON
//                 GestureDetector(
//                   onTap: () {
//                     Get.offAllNamed(Routes.MAIN_HOME);
//                   },

//                   child: Container(
//                     width: 40.w,
//                     height: 40.w,

//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(.06),
//                     ),

//                     child: Icon(
//                       Icons.arrow_back_ios_new,
//                       color: Colors.white,
//                       size: 18.sp,
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 40.h),

//                 /// ICON
//                 Center(
//                   child: Container(
//                     width: 90.w,
//                     height: 90.w,

//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Color(0xffF6E2B3),
//                     ),

//                     child: Icon(
//                       Icons.person,
//                       size: 40.sp,
//                       color: Colors.orange,
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 30.h),

//                 /// TITLE
//                 Center(
//                   child: Text(
//                     "Let's get started",
//                     style: TextStyle(
//                       fontSize: 28.sp,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 10.h),

//                 /// SUBTITLE
//                 Center(
//                   child: Text(
//                     "Enter your phone number to create your account and place orders faster.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: Colors.white60, fontSize: 14.sp),
//                   ),
//                 ),

//                 SizedBox(height: 40.h),

//                 /// COUNTRY
//                 const RegisterCountryPicker(),

//                 SizedBox(height: 20.h),

//                 /// PHONE
//                 /// PHONE FIELD
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 16.w),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14.r),
//                     color: Colors.white.withOpacity(.05),
//                   ),
//                   child: Row(
//                     children: [
//                       /// COUNTRY CODE
//                       Obx(
//                         () => Text(
//                           controller.countryCode.value,
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),

//                       SizedBox(width: 10.w),

//                       /// DIVIDER
//                       Container(height: 20.h, width: 1, color: Colors.white24),

//                       SizedBox(width: 10.w),

//                       /// PHONE INPUT
//                       Expanded(
//                         child: TextField(
//                           keyboardType: TextInputType.phone,
//                           style: const TextStyle(color: Colors.white),

//                           decoration: const InputDecoration(
//                             border: InputBorder.none,
//                             hintText: "Enter phone number",
//                             hintStyle: TextStyle(color: Colors.white38),
//                           ),

//                           onChanged: (v) {
//                             controller.phone.value = v;
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 80.h),

//                 /// BUTTON
//                 registerPrimaryButton(
//                   text: "Continue",
//                   onTap: controller.sendOtp,
//                 ),

//                 SizedBox(height: 16.h),

//                 /// TERMS
//                 Center(
//                   child: Text(
//                     "By continuing, you agree to our Terms of Service and Privacy Policy. Your information helps us make ordering faster.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: Colors.white38, fontSize: 11.sp),
//                   ),
//                 ),

//                 SizedBox(height: 30.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
