import 'package:flutter/material.dart';

Widget card({required Widget child}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xff121A3A),
      borderRadius: BorderRadius.circular(16),
    ),
    child: child,
  );
}