import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget otpInputBox(TextEditingController controller) {
  return TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    maxLength: 6,

    textAlign: TextAlign.center,

    style: TextStyle(
      color: Colors.white,
      fontSize: 22.sp,
      letterSpacing: 18,
      fontWeight: FontWeight.bold,
    ),

    decoration: InputDecoration(
      counterText: "",

      filled: true,
      fillColor: Colors.white.withOpacity(.05),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
