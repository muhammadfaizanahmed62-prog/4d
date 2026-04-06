// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

// Widget registerPhoneField(RegisterScreenController controller) {
//   return Container(
//     padding: EdgeInsets.symmetric(horizontal: 16.w),

//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(14.r),
//       color: Colors.white.withOpacity(.05),
//     ),

//     child: Row(
//       children: [
//         /// COUNTRY CODE
//         Obx(
//           () => Text(
//             controller.countryCode.value,
//             style: const TextStyle(color: Colors.white),
//           ),
//         ),

//         SizedBox(width: 10.w),

//         Container(width: 1, height: 20, color: Colors.white24),

//         SizedBox(width: 10.w),

//         /// PHONE INPUT
//         Expanded(
//           child: TextField(
//             keyboardType: TextInputType.phone,
//             style: const TextStyle(color: Colors.white),

//             onChanged: (v) {
//               controller.phone.value = v;
//             },

//             decoration: const InputDecoration(
//               hintText: "Enter phone number",
//               hintStyle: TextStyle(color: Colors.white38),
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
