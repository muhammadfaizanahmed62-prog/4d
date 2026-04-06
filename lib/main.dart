import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/services/notification_service.dart';
import 'package:fourd_app/app/services/theme_controller.dart';
import 'package:fourd_app/firebase_options.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.init();
  final themeController = Get.put(ThemeController());
  runApp(
    ScreenUtilInit(
      designSize: const Size(
        375,
        812,
      ), // iPhone X design size (industry standard)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Obx(
          () => GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: "4Dimensions",

            theme: ThemeData(
  scaffoldBackgroundColor: Colors.white,
  brightness: Brightness.light, // ✅ ADD THIS
),

darkTheme: ThemeData(
  scaffoldBackgroundColor: const Color(0xff0B1026),
  brightness: Brightness.dark, // ✅ ADD THIS (MOST IMPORTANT)
),

            themeMode: themeController.isDark.value
                ? ThemeMode.dark
                : ThemeMode.light,

            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
          ),
        );
      },
    ),
  );
}
