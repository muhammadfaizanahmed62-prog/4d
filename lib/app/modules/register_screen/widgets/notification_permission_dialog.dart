import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:get/get.dart';

class NotificationPermissionDialog extends StatelessWidget {
  final VoidCallback onEnable;

  const NotificationPermissionDialog({super.key, required this.onEnable});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,

      child: Container(
        padding: const EdgeInsets.all(24),

        decoration: BoxDecoration(
          color: const Color(0xff141A3A),
          borderRadius: BorderRadius.circular(22),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// ICON
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                ),
              ),
              child: const Icon(
                Icons.notifications_active,
                color: Colors.white,
                size: 34,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Stay Updated",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Get real-time alerts about your orders,\nshipping updates and exclusive offers.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 25),

            /// ENABLE BUTTON
            GestureDetector(
              onTap: onEnable,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Enable Notifications",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// SKIP
            TextButton(
              onPressed: () async {
                final controller = Get.find<MainHomeController>();

                await controller.saveNotificationPreference(false);

                controller.notificationsEnabled.value = false;

                Get.back();
              },
              child: const Text(
                "Not Now",
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
