import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/customizer_page_controller.dart';

class LayersPanel extends GetView<CustomizerPageController> {
  const LayersPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xff0B1026),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Obx(() {
        return ListView(
          children: [
            const Text("Layers",
                style: TextStyle(color: Colors.white)),

            /// TEXT LAYERS
            ...List.generate(controller.layers.length, (i) {
              final item = controller.layers[i];

              return ListTile(
                title: Text(item.name,
                    style: const TextStyle(color: Colors.white)),

                leading: const Icon(Icons.text_fields,
                    color: Colors.white),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        item.isVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          controller.toggleTextVisibility(i),
                    ),
                    IconButton(
                      icon: Icon(
                        item.isLocked
                            ? Icons.lock
                            : Icons.lock_open,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          controller.toggleTextLock(i),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_upward,
                          color: Colors.white),
                      onPressed: () =>
                          controller.moveTextUp(i),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_downward,
                          color: Colors.white),
                      onPressed: () =>
                          controller.moveTextDown(i),
                    ),
                  ],
                ),
              );
            }),

            /// IMAGE LAYERS
            ...List.generate(controller.imageLayers.length, (i) {
              final item = controller.imageLayers[i];

              return ListTile(
                title: Text(item.name,
                    style: const TextStyle(color: Colors.white)),

                leading:
                    const Icon(Icons.image, color: Colors.white),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        item.isVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          controller.toggleImageVisibility(i),
                    ),
                    IconButton(
                      icon: Icon(
                        item.isLocked
                            ? Icons.lock
                            : Icons.lock_open,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          controller.toggleImageLock(i),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_upward,
                          color: Colors.white),
                      onPressed: () =>
                          controller.moveImageUp(i),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_downward,
                          color: Colors.white),
                      onPressed: () =>
                          controller.moveImageDown(i),
                    ),
                  ],
                ),
              );
            }),
          ],
        );
      }),
    );
  }
}