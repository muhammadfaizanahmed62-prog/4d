import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  RxBool isDark = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  void toggleTheme(bool value) async {
    isDark.value = value;

    final box = await Hive.openBox("settings");
    await box.put("darkMode", value);

    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void loadTheme() async {
    final box = await Hive.openBox("settings");
    bool saved = box.get("darkMode", defaultValue: true);

    isDark.value = saved;

    Get.changeThemeMode(saved ? ThemeMode.dark : ThemeMode.light);
  }
}