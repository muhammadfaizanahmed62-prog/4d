import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget notificationSecondaryButton({
  required String text,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,

    child: Container(
      height: 56.h,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: Colors.white24),
      ),

      child: Center(
        child: Text(
          text,
          style: TextStyle(color: Colors.white70, fontSize: 15.sp),
        ),
      ),
    ),
  );
}
