import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/nav_home_main_controller.dart';

class HomeSearchBar extends GetView<NavHomeMainController> {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      onChanged: controller.onSearch,

      decoration: InputDecoration(
        hintText: "Search products...",
        hintStyle: TextStyle(
          color: isDark ? Colors.white54 : Colors.black54,
        ),

        prefixIcon: Icon(
          Icons.search,
          color: isDark ? Colors.white : Colors.black,
        ),

        filled: true,
        fillColor: isDark ? const Color(0xff141A3A) : Colors.grey.shade200,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}