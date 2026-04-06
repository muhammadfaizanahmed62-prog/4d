import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget registerNameTextField(Function(String) onChanged) {
  return Container(
    height: 60.h,

    padding: EdgeInsets.symmetric(horizontal: 16.w),

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14.r),
      color: Colors.white.withOpacity(.05),
      border: Border.all(color: Colors.white12),
    ),

    child: TextField(
      style: const TextStyle(color: Colors.white),

      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: "Full name",
        hintStyle: TextStyle(color: Colors.white38),
        prefixIcon: Icon(Icons.person_outline, color: Colors.white38),
      ),

      onChanged: onChanged,
    ),
  );
}
