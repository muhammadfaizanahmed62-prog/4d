import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fourd_app/app/modules/customizer_page/controllers/customizer_page_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import '../controllers/draft_designs_controller.dart';

class DraftDesignsView extends GetView<DraftDesignsController> {
  const DraftDesignsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text("Draft Designs"),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.draftFiles.isEmpty) {
          return Center(
            child: Text(
              "No drafts yet",
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.draftFiles.length,
          itemBuilder: (context, index) {
            final file = controller.draftFiles[index];

            final data = jsonDecode(file.readAsStringSync());

            return _designCard(context, file, data);
          },
        );
      }),
    );
  }

  /// 🔥 CARD UI
  Widget _designCard(BuildContext context, File file, Map data) {
    return GestureDetector(
      onTap: () {
        final data = jsonDecode(file.readAsStringSync());

        final customizerController = Get.find<CustomizerPageController>();

        /// ✅ FIXED (PATH PASS)
        customizerController.loadDesignFromJson(data, file.path);

        Get.toNamed(Routes.CUSTOMIZER_PAGE);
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
            /// 🔥 PREVIEW BOX
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black12,
              ),
              child: const Icon(
                Icons.design_services,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 12),

            /// 🔥 TEXT INFO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Draft Design",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    file.path.split("/").last,
                    style: const TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),

            /// ✏️ CONTINUE EDITING
            IconButton(
              onPressed: () {
                final data = jsonDecode(file.readAsStringSync());

                final customizerController =
                    Get.find<CustomizerPageController>();

                /// ✅ LOAD + CONTINUE
                customizerController.loadDesignFromJson(
                  data,
                  file.path,
                );

                Get.toNamed(Routes.CUSTOMIZER_PAGE);
              },
              icon: const Icon(Icons.edit, color: Colors.orange),
            ),

            /// 🗑 DELETE
            IconButton(
              onPressed: () {
                file.deleteSync();
                controller.loadDrafts();

                Get.snackbar(
                  "Deleted",
                  "Draft removed",
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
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