import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/customizer_page/widgets/layers_panel.dart';
import 'package:fourd_app/app/modules/main_home/controllers/main_home_controller.dart';
import 'package:fourd_app/app/routes/app_pages.dart';
import 'package:fourd_app/app/services/cart_services.dart';
import 'package:get/get.dart';
import '../controllers/customizer_page_controller.dart';

class CustomizerPageView extends GetView<CustomizerPageController> {
  const CustomizerPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B1026),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// 💾 SAVE DESIGN
                  Obx(() {
                    return GestureDetector(
                      onTap:
                          controller.isSavingDesign.value ||
                              controller.selectedShirt.value.isEmpty
                          ? null
                          : () async {
                              final main = Get.find<MainHomeController>();

                              final allowed = await main.requireAuth();

                              if (!allowed) return;

                              controller.saveCurrentDesign(isDraft: false);
                            },

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                          ),
                        ),
                        child: Row(
                          children: [
                            controller.isSavingDesign.value
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.save,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                            const SizedBox(width: 6),
                            const Text(
                              "Save My Design",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(width: 12),

                  /// 🛒 ADD TO CART 🔥 NEW
                  Obx(
                    () => GestureDetector(
                      onTap:
                          controller.isAddingToCart.value ||
                              controller.selectedShirt.value.isEmpty
                          ? null
                          : () async {
                              /// 🔒 DOUBLE SAFETY
                              if (controller.selectedShirt.value.isEmpty) {
                                Get.snackbar(
                                  "Select Product",
                                  "Please select a shirt first",
                                );
                                return;
                              }

                              controller.isAddingToCart.value = true;

                              try {
                                final main = Get.find<MainHomeController>();
                                final allowed = await main.requireAuth();
                                if (!allowed) return;

                                await Future.delayed(
                                  const Duration(milliseconds: 300),
                                );

                                final snapshot = await controller
                                    .generateSnapshot();
                                final product = controller.selectedProduct;

                                await CartService.addToCart({
                                  "name": product["name"],
                                  "price": product["price"],
                                  "image": product["image"],
                                  "designImage": snapshot,
                                });

                                Get.showSnackbar(
                                  GetSnackBar(
                                    snackPosition: SnackPosition.TOP,
                                    margin: const EdgeInsets.all(14),
                                    borderRadius: 18,
                                    backgroundColor: Colors.transparent,
                                    duration: const Duration(seconds: 2),

                                    messageText: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),

                                        /// 🔥 GRADIENT
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xff00C853),
                                            Color(0xff1ED760),
                                          ],
                                        ),

                                        /// 🔥 SHADOW GLOW
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(
                                              0xff00C853,
                                            ).withOpacity(0.6),
                                            blurRadius: 25,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                      ),

                                      child: Row(
                                        children: [
                                          /// 🔥 ICON WITH GLASS BG
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white.withOpacity(
                                                0.2,
                                              ),
                                            ),
                                            child: const Icon(
                                              Icons.check_rounded,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                          ),

                                          const SizedBox(width: 12),

                                          /// 🔥 TEXT
                                          const Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Added to Cart",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                SizedBox(height: 2),
                                                Text(
                                                  "Your item has been successfully added",
                                                  style: TextStyle(
                                                    color: Colors.white70,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          /// ❌ CLOSE BUTTON
                                          GestureDetector(
                                            onTap: () =>
                                                Get.closeCurrentSnackbar(),
                                            child: const Icon(
                                              Icons.close,
                                              color: Colors.white70,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );

                                final shouldLeave = await controller
                                    .confirmExit();

                                if (shouldLeave) {
                                  Get.toNamed(Routes.CART_LIST);
                                }
                              } catch (e) {
                                Get.snackbar("Error", "Failed to add to cart");
                              } finally {
                                controller.isAddingToCart.value = false;
                              }
                            },

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white.withOpacity(0.08),
                          border: Border.all(color: const Color(0xff4A5BFF)),
                        ),
                        child: Row(
                          children: [
                            controller.isAddingToCart.value
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.shopping_cart_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                            const SizedBox(width: 6),
                            Text(
                              controller.isAddingToCart.value
                                  ? "Adding..."
                                  : "Add to Cart",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // /// 📝 SAVE DRAFT
                  // Obx(() {
                  //   return GestureDetector(
                  //     onTap:
                  //         controller.isSavingDraft.value ||
                  //             controller.selectedShirt.value.isEmpty
                  //         ? null
                  //         : () async {
                  //             final main = Get.find<MainHomeController>();

                  //             final allowed = await main.requireAuth();

                  //             if (!allowed) return;

                  //             controller.saveCurrentDesign(isDraft: true);
                  //           },

                  //     child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //         horizontal: 14,
                  //         vertical: 10,
                  //       ),
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(30),
                  //         color: Colors.white.withOpacity(0.08),
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           controller.isSavingDraft.value
                  //               ? const SizedBox(
                  //                   width: 16,
                  //                   height: 16,
                  //                   child: CircularProgressIndicator(
                  //                     color: Colors.orange,
                  //                     strokeWidth: 2,
                  //                   ),
                  //                 )
                  //               : const Icon(
                  //                   Icons.edit,
                  //                   color: Colors.orange,
                  //                   size: 18,
                  //                 ),
                  //           const SizedBox(width: 6),
                  //           const Text(
                  //             "Save Draft",
                  //             style: TextStyle(
                  //               color: Colors.white,
                  //               fontWeight: FontWeight.w500,
                  //               fontSize: 13,
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   );
                  // }),
                ],
              ),
            ),

            /// 🔥 CANVAS
            Expanded(
              child: Center(
                child: RepaintBoundary(
                  key: controller.previewKey,
                  child: Obx(() {
                    return Stack(
                      children: [
                        /// 👕 SHIRT (UPDATED 🔥)
                        Center(
                          child: Obx(() {
                            if (controller.isFullImageMode.value &&
                                controller.selectedImageIndex.value != -1) {
                              final img =
                                  controller.imageLayers[controller
                                      .selectedImageIndex
                                      .value];

                              return Image.file(
                                img.image,
                                height: 300,
                                fit: BoxFit.cover,
                              );
                            }

                            final isLocked =
                                controller.selectedShirt.value.isEmpty;

                            if (isLocked) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.lock_outline,
                                    color: Colors.white54,
                                    size: 60,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    "Select a product to start customizing",
                                    style: TextStyle(color: Colors.white54),
                                  ),
                                ],
                              );
                            }

                            return ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                controller.shirtColor.value,
                                BlendMode.modulate,
                              ),
                              child: Image.asset(
                                controller.selectedShirt.value,
                                height: 300,
                              ),
                            );
                          }),
                        ),

                        /// 🖼 IMAGE LAYERS (UPDATED 🔥)
                        ...List.generate(controller.imageLayers.length, (
                          index,
                        ) {
                          final layer = controller.imageLayers[index];

                          /// 🔥 VISIBILITY CHECK
                          if (!layer.isVisible) return const SizedBox();
                          return Positioned(
                            left: layer.position.dx,
                            top: layer.position.dy,
                            child: GestureDetector(
                              onTap: () => controller.selectImage(index),

                              onScaleUpdate: layer.isLocked
                                  ? null
                                  : (details) {
                                      controller.updateImagePosition(
                                        index,
                                        layer.position +
                                            details.focalPointDelta,
                                      );

                                      controller.updateImageTransform(
                                        index,
                                        layer.scale * details.scale,
                                        layer.rotation + details.rotation,
                                      );
                                    },

                              child: Transform.rotate(
                                angle: layer.rotation,
                                child: Transform.scale(
                                  scale: layer.scale,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border:
                                          controller.selectedImageIndex.value ==
                                              index
                                          ? Border.all(
                                              color: Colors.blue,
                                              width: 2,
                                            )
                                          : null,
                                    ),
                                    child: Image.file(layer.image, width: 120),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),

                        /// 🔥 TEXT LAYERS
                        ...List.generate(controller.layers.length, (index) {
                          final layer = controller.layers[index];

                          /// 🔥 VISIBILITY CHECK
                          if (!layer.isVisible) return const SizedBox();
                          return Positioned(
                            left: layer.position.dx,
                            top: layer.position.dy,
                            child: GestureDetector(
                              onTap: () => controller.selectLayer(index),

                              onScaleUpdate: layer.isLocked
                                  ? null
                                  : (details) {
                                      controller.updatePosition(
                                        index,
                                        layer.position +
                                            details.focalPointDelta,
                                      );

                                      controller.updateTransform(
                                        index,
                                        layer.scale * details.scale,
                                        layer.rotation + details.rotation,
                                      );
                                    },

                              child: Transform.rotate(
                                angle: layer.rotation,
                                child: Transform.scale(
                                  scale: layer.scale,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      border:
                                          controller.selectedIndex.value ==
                                              index
                                          ? Border.all(color: Colors.blue)
                                          : null,
                                    ),
                                    child: Stack(
                                      children: [
                                        /// 🔥 STROKE (OUTLINE)
                                        if (layer.strokeWidth > 0)
                                          Text(
                                            layer.text,
                                            textAlign: layer.textAlign,
                                            style: TextStyle(
                                              fontSize: layer.fontSize,
                                              fontWeight: layer.fontWeight,
                                              fontStyle: layer.fontStyle,
                                              foreground: Paint()
                                                ..style = PaintingStyle.stroke
                                                ..strokeWidth =
                                                    layer.strokeWidth
                                                ..color = layer.strokeColor,
                                            ),
                                          ),

                                        /// 🔥 MAIN TEXT
                                        Text(
                                          layer.text,
                                          textAlign: layer.textAlign,
                                          style: TextStyle(
                                            color: layer.color,
                                            fontSize: layer.fontSize,
                                            fontWeight: layer.fontWeight,
                                            fontStyle: layer.fontStyle,

                                            /// SHADOW
                                            shadows: layer.hasShadow
                                                ? [
                                                    Shadow(
                                                      color: Colors.black,
                                                      blurRadius: 6,
                                                      offset: Offset(2, 2),
                                                    ),
                                                  ]
                                                : [],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  }),
                ),
              ),
            ),

            /// 🔽 CONTROLS
            SingleChildScrollView(
              child: Column(
                children: [
                  /// ✍️ TEXT INPUT
                  Obx(() {
                    if (!controller.showTextField.value ||
                        controller.selectedShirt.value.isEmpty) {
                      return const SizedBox();
                    }

                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              onChanged: controller.updateText,
                              decoration: InputDecoration(
                                hintText: "Edit Text...",
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: controller.closeTextField,
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                    );
                  }),

                  /// 🔤 TEXT CONTROLS
                  Obx(() {
                    if (!controller.isEditingText.value ||
                        controller.selectedIndex.value == -1 ||
                        controller.selectedShirt.value.isEmpty) {
                      return const SizedBox();
                    }

                    return Row(
                      children: [
                        IconButton(
                          onPressed: controller.decreaseSize,
                          icon: const Icon(Icons.remove, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: controller.increaseSize,
                          icon: const Icon(Icons.add, color: Colors.white),
                        ),

                        const Spacer(),

                        /// ✅ DONE BUTTON (NEW)
                        IconButton(
                          onPressed: controller.doneEditingText,
                          icon: const Icon(Icons.check, color: Colors.green),
                        ),

                        /// 🗑 DELETE
                        IconButton(
                          onPressed: controller.deleteLayer,
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    );
                  }),

                  Obx(() {
                    if (!controller.isEditingText.value ||
                        controller.selectedIndex.value == -1 ||
                        controller.selectedShirt.value.isEmpty) {
                      return const SizedBox();
                    }

                    final layer =
                        controller.layers[controller.selectedIndex.value];

                    return Column(
                      children: [
                        /// 🔥 FONT SIZE
                        Slider(
                          value: layer.fontSize,
                          min: 10,
                          max: 60,
                          onChanged: controller.updateFontSize,
                        ),

                        /// 🔥 BOLD / ITALIC
                        Row(
                          children: [
                            IconButton(
                              onPressed: controller.toggleBold,
                              icon: const Icon(
                                Icons.format_bold,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: controller.toggleItalic,
                              icon: const Icon(
                                Icons.format_italic,
                                color: Colors.white,
                              ),
                            ),

                            const Spacer(),

                            /// ALIGN
                            IconButton(
                              onPressed: () =>
                                  controller.setAlign(TextAlign.left),
                              icon: const Icon(
                                Icons.format_align_left,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  controller.setAlign(TextAlign.center),
                              icon: const Icon(
                                Icons.format_align_center,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  controller.setAlign(TextAlign.right),
                              icon: const Icon(
                                Icons.format_align_right,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        /// 🔥 STROKE + SHADOW
                        Row(
                          children: [
                            const Text(
                              "Stroke",
                              style: TextStyle(color: Colors.white),
                            ),

                            Expanded(
                              child: Slider(
                                value: layer.strokeWidth,
                                min: 0,
                                max: 6,
                                onChanged: controller.updateStroke,
                              ),
                            ),

                            IconButton(
                              onPressed: controller.toggleShadow,
                              icon: const Icon(
                                Icons.blur_on,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }),

                  /// 🖼 IMAGE CONTROLS 🔥
                  Obx(() {
                    if (!controller.showImageControls.value ||
                        controller.selectedImageIndex.value == -1 ||
                        controller.selectedShirt.value.isEmpty) {
                      return const SizedBox();
                    }

                    return Row(
                      children: [
                        IconButton(
                          onPressed: controller.decreaseImageSize,
                          icon: const Icon(Icons.remove, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: controller.increaseImageSize,
                          icon: const Icon(Icons.add, color: Colors.white),
                        ),

                        const Spacer(),

                        /// ✅ SAVE (ONLY THIS)
                        IconButton(
                          onPressed: controller.saveImageLayer,
                          icon: const Icon(Icons.check, color: Colors.green),
                        ),

                        /// 🗑 DELETE
                        IconButton(
                          onPressed: controller.deleteImage,
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    );
                  }),
                  const SizedBox(height: 10),

                  /// 🔧 TOOLS ROW
                  Obx(() {
                    return Row(
                      children: [
                        _tool(
                          Icons.text_fields,
                          controller.selectedShirt.value.isEmpty
                              ? () {}
                              : controller.addText,
                        ),

                        _tool(
                          Icons.color_lens,
                          controller.selectedShirt.value.isEmpty
                              ? () {}
                              : () => controller.openColorPicker(context),
                        ),

                        _tool(
                          Icons.image,
                          controller.selectedShirt.value.isEmpty
                              ? () {}
                              : controller.pickImage,
                        ),

                        /// 🧱 LAYERS BUTTON (NEW 🔥)
                        _tool(Icons.layers, () {
                          Get.bottomSheet(const LayersPanel());
                        }),
                      ],
                    );
                  }),

                  const SizedBox(height: 10),

                  /// 🎨 COLORS
                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _color(Colors.white),
                        _color(Colors.black),
                        _color(Colors.red),
                        _color(Colors.blue),
                        _color(Colors.green),
                        _color(Colors.orange),
                        _color(Colors.purple),
                        _color(Colors.teal),
                        _color(Colors.deepOrange),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _color(Color color) {
    return GestureDetector(
      onTap: () {
        if (controller.selectedShirt.value.isEmpty) return;
        if (controller.isEditingText.value &&
            controller.selectedIndex.value != -1) {
          /// TEXT COLOR
          controller.updateTextColor(color);
        } else {
          /// SHIRT COLOR
          controller.changeColor(color);
        }
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  Widget _tool(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
            ),
          ),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}
