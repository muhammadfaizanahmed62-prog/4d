import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget registerAddressField({
  required String hint,
  required IconData icon,
  required Function(String) onChanged,
}) {
  return Container(
    height: 58.h,
    padding: EdgeInsets.symmetric(horizontal: 16.w),

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14.r),
      color: Colors.white.withOpacity(.05),
      border: Border.all(color: Colors.white12),
    ),

    child: TextField(
      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: Colors.white38),
      ),

      onChanged: onChanged,
    ),
  );
}
