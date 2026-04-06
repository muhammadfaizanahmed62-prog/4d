import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fourd_app/app/modules/saved_design/controllers/saved_design_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:vibration/vibration.dart';

class SavedDesignView extends GetView<SavedDesignController> {
  const SavedDesignView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(title: const Text("Saved Designs"), centerTitle: true),

      body: Obx(() {
        if (controller.savedDesigns.isEmpty) {
          return Center(
            child: Text(
              "No saved designs",
              style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.savedDesigns.length,
          itemBuilder: (context, index) {
            final doc = controller.savedDesigns[index];

            final data = Map<String, dynamic>.from(doc["data"]); // ✅ FIX

            return _designCard(context, doc);
          },
        );
      }),
    );
  }

  Widget _designCard(BuildContext context, QueryDocumentSnapshot doc) {
    final data = Map<String, dynamic>.from(doc["data"]);
    final docId = doc.id;
    return GestureDetector(
      onTap: () {
        Get.offAllNamed(
          Routes.MAIN_HOME,
          arguments: {
            "openCustomizer": true,
            "designData": data,
            "docId": docId,
          },
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xff141A3A),
        ),

        child: Row(
          children: [
            /// PREVIEW
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black12,
              ),
              child: const Icon(Icons.design_services, color: Colors.white),
            ),

            const SizedBox(width: 12),

            /// INFO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc["name"] ?? "Design",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(docId, style: const TextStyle(color: Colors.white54)),
                ],
              ),
            ),

            /// EDIT
            IconButton(
              onPressed: () {
                Get.offAllNamed(
                  Routes.MAIN_HOME,
                  arguments: {
                    "openCustomizer": true,
                    "designData": data,
                    "docId": docId,
                  },
                );
              },
              icon: const Icon(Icons.edit, color: Colors.blue),
            ),

            /// DELETE
            IconButton(
              onPressed: () async {
                /// 🔥 VIBRATION CHECK
                if (await Vibration.hasVibrator() ?? false) {
                  Vibration.vibrate(duration: 120); // short strong tap
                }
                await controller.deleteDesign(docId);

                Get.rawSnackbar(
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Colors.transparent,
                  margin: const EdgeInsets.all(14),
                  duration: const Duration(seconds: 2),

                  messageText: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [Color(0xffFF4B4B), Color(0xffFF0000)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 1,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        /// 🔥 ICON WITH GLOW
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.15),
                          ),
                          child: const Icon(
                            Icons.delete_forever,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// TEXT
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Deleted",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Design removed successfully",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// 🔥 CLOSE BUTTON
                        GestureDetector(
                          onTap: () => Get.closeCurrentSnackbar(),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
