import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:fourd_app/app/modules/customizer_page/widgets/layers_panel.dart';
import 'package:fourd_app/app/services/design_service.dart';
import 'package:get/get.dart';
import 'dart:math';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vibration/vibration.dart';

class DesignLayer {
  String id;
  Offset position;
  double scale;
  double rotation;
  String text;
  Color color;

  double fontSize;
  FontWeight fontWeight;
  FontStyle fontStyle;
  TextAlign textAlign;
  Color strokeColor;
  double strokeWidth;
  bool hasShadow;

  /// 🔥 NEW
  bool isVisible;
  bool isLocked;
  String name;

  DesignLayer({
    required this.id,
    required this.position,
    this.scale = 1,
    this.rotation = 0,
    required this.text,
    this.color = Colors.white,
    this.fontSize = 18,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.textAlign = TextAlign.center,
    this.strokeColor = Colors.black,
    this.strokeWidth = 0,
    this.hasShadow = false,

    /// 🔥 NEW DEFAULTS
    this.isVisible = true,
    this.isLocked = false,
    this.name = "Text Layer",
  });
}

class ImageLayer {
  File image;
  Offset position;
  double scale;
  double rotation;

  bool isVisible;
  bool isLocked;
  String name;

  ImageLayer({
    required this.image,
    this.position = const Offset(100, 100),
    this.scale = 1,
    this.rotation = 0,
    this.isVisible = true,
    this.isLocked = false,
    this.name = "Image Layer",
  });
}

class CustomizerPageController extends GetxController {
  Rx<Color> shirtColor = Colors.white.obs;
  RxList<ImageLayer> imageLayers = <ImageLayer>[].obs;
  RxInt selectedImageIndex = (-1).obs;
  RxBool isFullImageMode = false.obs;
  RxBool showImageControls = false.obs;
  RxBool isEditingText = false.obs;
  RxBool isSavingDesign = false.obs;
  RxBool isSavingDraft = false.obs;
  RxString currentDesignPath = "".obs; // 🔥 important
  RxString selectedShirt = "".obs;
  final GlobalKey previewKey = GlobalKey();
  final isAddingToCart = false.obs;

  Future<String> generateSnapshot() async {
  try {
    RenderRepaintBoundary boundary =
        previewKey.currentContext!.findRenderObject()
            as RenderRepaintBoundary;

    ui.Image image = await boundary.toImage(pixelRatio: 3.0);

    ByteData? byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);

    final pngBytes = byteData!.buffer.asUint8List();

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');

    await file.writeAsBytes(pngBytes);

    /// 🔥 UPLOAD TO FIREBASE
    final url = await uploadToFirebase(file);

    return url;
  } catch (e) {
    print("SNAPSHOT ERROR: $e");
    return "";
  }
}
Future<String> uploadToFirebase(File file) async {
  try {
    final ref = FirebaseStorage.instance
        .ref()
        .child("designs/${DateTime.now().millisecondsSinceEpoch}.png");

    await ref.putFile(file);

    final url = await ref.getDownloadURL();

    return url;
  } catch (e) {
    print("UPLOAD ERROR: $e");
    return "";
  }
}

  RxMap<String, dynamic> selectedProduct = <String, dynamic>{}.obs;

  void setProductData(Map<String, dynamic> data) {
    selectedProduct.value = data;
  }

  Future<bool> confirmExit() async {
    final result = await Get.dialog<bool>(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xff0B1026), Color(0xff141A3A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 🔥 ICON WITH GLOW
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xffFF4D4D), Color(0xffFF7A7A)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.6),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.warning_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),

              const SizedBox(height: 18),

              /// TITLE
              const Text(
                "Leave Customizer?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              /// DESCRIPTION
              const Text(
                "Your current design will be permanently lost.\nAre you sure you want to leave?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 22),

              /// BUTTONS
              Row(
                children: [
                  /// KEEP EDITING
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.back(result: false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white.withOpacity(0.08),
                        ),
                        child: const Center(
                          child: Text(
                            "Keep Editing",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// LEAVE NOW
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.back(result: true);

                        /// 🔥 RESET + EXIT
                        resetCustomizer();
                        Get.back();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xffFF4D4D), Color(0xffFF7A7A)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.4),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Leave Now",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );

    return result ?? false;
  }

  void resetCustomizer() {
    /// 🎨 RESET EVERYTHING
    shirtColor.value = Colors.white;

    layers.clear();
    imageLayers.clear();

    selectedIndex.value = -1;
    selectedImageIndex.value = -1;

    isEditingText.value = false;
    showTextField.value = false;
    showImageControls.value = false;
    isFullImageMode.value = false;

    selectedShirt.value = "";

    currentDesignPath.value = "";

    /// 🔥🔥 IMPORTANT FIX
    isSavingDesign.value = false;
    isSavingDraft.value = false;
  }

  void setShirt(String path) {
    selectedShirt.value = path;

    /// reset states
    selectedIndex.value = -1;
    selectedImageIndex.value = -1;
    isEditingText.value = false;
    showTextField.value = false;
    showImageControls.value = false;

    selectedShirt.refresh();
  }

  Future<String?> askFileName() async {
    final TextEditingController nameController = TextEditingController();

    return await Get.dialog<String>(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xff0B1026), Color(0xff141A3A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 🔥 ICON HEADER
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.design_services,
                  color: Colors.white,
                  size: 32,
                ),
              ),

              const SizedBox(height: 18),

              /// TITLE
              const Text(
                "Name Your Design",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 10),

              /// SUBTEXT
              const Text(
                "Give your design a unique name to save it.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),

              const SizedBox(height: 20),

              /// 🔥 INPUT FIELD (PREMIUM)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff6B4EFF)],
                  ),
                ),
                padding: const EdgeInsets.all(1),

                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xff0B1026),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Colors.white,

                    decoration: const InputDecoration(
                      hintText: "My Design",
                      hintStyle: TextStyle(color: Colors.white38),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              /// 🔥 BUTTONS
              Row(
                children: [
                  /// CANCEL
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white.withOpacity(0.08),
                        ),
                        child: const Center(
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// SAVE BUTTON
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        final text = nameController.text.trim();

                        /// 🔥 VIBRATION CHECK
                        if (await Vibration.hasVibrator() ?? false) {
                          Vibration.vibrate(duration: 120); // short strong tap
                        }

                        if (text.isEmpty) {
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
                                  colors: [
                                    Color(0xffFF3B3B),
                                    Color(0xffC70000),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.red.withOpacity(0.6),
                                    blurRadius: 25,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),

                              child: Row(
                                children: [
                                  /// ⚠️ ICON WITH GLOW BG
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withOpacity(0.15),
                                    ),
                                    child: const Icon(
                                      Icons.warning_amber_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  /// TEXT
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Oops!",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          "Please enter a design name",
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
                          return;
                        }

                        Get.back(result: text);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.4),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Save Design",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> loadDesignFromJson(
    Map<String, dynamic> data,
    String docId,
  ) async {
    /// 🔥 SAVE CURRENT FILE PATH
    currentDesignPath.value = docId;

    /// 🔥 RESET EVERYTHING
    layers.clear();
    imageLayers.clear();

    selectedIndex.value = -1;
    selectedImageIndex.value = -1;
    showTextField.value = false;
    showImageControls.value = false;
    isFullImageMode.value = false;

    /// ✅🔥 YAHAN LAGANA HAI (MOST IMPORTANT)
    selectedShirt.value = data["shirt"] ?? "";
    selectedShirt.refresh();

    await Future.delayed(const Duration(milliseconds: 50));

    /// 🎨 SAFE COLOR LOAD
    try {
      shirtColor.value = Color(data["shirtColor"] ?? Colors.white.value);
    } catch (e) {
      shirtColor.value = Colors.white;
    }

    /// 🔤 LOAD TEXTS (SAFE)
    if (data["texts"] != null) {
      for (var t in data["texts"]) {
        layers.add(
          DesignLayer(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            position: Offset(
              (t["x"] ?? 100).toDouble(),
              (t["y"] ?? 100).toDouble(),
            ),
            text: t["text"] ?? "TEXT",
            scale: (t["scale"] ?? 1).toDouble(),
            rotation: (t["rotation"] ?? 0).toDouble(),
            color: Color(t["color"] ?? Colors.white.value),
          ),
        );
      }
    }

    /// 🖼 LOAD IMAGES (SAFE)
    if (data["images"] != null) {
      for (var img in data["images"]) {
        final path = img["path"];

        if (path != null && File(path).existsSync()) {
          imageLayers.add(
            ImageLayer(
              image: File(path),
              position: Offset(
                (img["x"] ?? 100).toDouble(),
                (img["y"] ?? 100).toDouble(),
              ),
              scale: (img["scale"] ?? 1).toDouble(),
            ),
          );
        }
      }
    }

    /// 🔥 FORCE UI UPDATE
    layers.refresh();
    imageLayers.refresh();
  }

  Future<void> saveCurrentDesign({bool isDraft = false}) async {
    try {
      /// 🔥 START LOADING
      if (isDraft) {
        if (isSavingDraft.value) return;
        isSavingDraft.value = true;
      } else {
        if (isSavingDesign.value) return;
        isSavingDesign.value = true;
      }

      /// 🔥 USER CHECK (VERY IMPORTANT)
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Get.snackbar("Login Required", "Please login first");

        isSavingDesign.value = false;
        isSavingDraft.value = false;
        return;
      }

      String? fileName;

      /// 🔥 ASK NAME ONLY IF NEW DESIGN
      if (currentDesignPath.value.isEmpty) {
        fileName = await askFileName();

        if (fileName == null || fileName.isEmpty) {
          isSavingDesign.value = false;
          isSavingDraft.value = false;
          return;
        }
      }

      final data = {
        "shirt": selectedShirt.value, // ✅ ADD THIS
        "shirtColor": shirtColor.value.value,
        "texts": layers.map((e) {
          return {
            "text": e.text,
            "x": e.position.dx,
            "y": e.position.dy,
            "scale": e.scale,
            "rotation": e.rotation,
            "color": e.color.value,
          };
        }).toList(),
        "images": imageLayers.map((e) {
          return {
            "path": e.image.path,
            "x": e.position.dx,
            "y": e.position.dy,
            "scale": e.scale,
          };
        }).toList(),
      };

      /// 🔥 FIREBASE SAVE
      if (currentDesignPath.value.isNotEmpty) {
        try {
          await DesignService.updateDesign(
            docId: currentDesignPath.value,
            data: data,
          );
        } catch (e) {
          print("🔥 UPDATE FAILED → creating new");
          final newId = await DesignService.saveDesign(
            name: fileName ?? "New Design",
            data: data,
            isDraft: isDraft,
          );

          currentDesignPath.value = newId;
        }
      } else {
        print("🔥 SAVING NEW DESIGN");

        /// 🔥🔥 THIS WAS MISSING
        final newId = await DesignService.saveDesign(
          name: fileName ?? "New Design",
          data: data,
          isDraft: isDraft,
        );

        currentDesignPath.value = newId;
      }

      /// ✅ SUCCESS SNACKBAR
      Get.showSnackbar(
        GetSnackBar(
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          borderRadius: 16,
          backgroundColor: Colors.transparent,
          duration: const Duration(seconds: 2),

          messageText: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xff1ED760), Color(0xff00C853)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Row(
              children: [
                /// ✅ ICON
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 18),
                ),

                const SizedBox(width: 12),

                /// TEXT
                Expanded(
                  child: Text(
                    isDraft
                        ? "Draft Saved Successfully"
                        : "Design Saved Successfully",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } catch (e) {
      /// ❌ ERROR HANDLE
      print("🔥 SAVE ERROR: $e");

      Get.snackbar("Error", e.toString());
    } finally {
      /// 🔥 ALWAYS STOP LOADING
      isSavingDesign.value = false;
      isSavingDraft.value = false;
    }
  }

  /// 👁 VISIBILITY
  void toggleTextVisibility(int index) {
    layers[index].isVisible = !layers[index].isVisible;
    layers.refresh();
  }

  void toggleImageVisibility(int index) {
    imageLayers[index].isVisible = !imageLayers[index].isVisible;
    imageLayers.refresh();
  }

  /// 🔒 LOCK
  void toggleTextLock(int index) {
    layers[index].isLocked = !layers[index].isLocked;
    layers.refresh();
  }

  void toggleImageLock(int index) {
    imageLayers[index].isLocked = !imageLayers[index].isLocked;
    imageLayers.refresh();
  }

  /// 🔄 REORDER TEXT
  void moveTextUp(int index) {
    if (index == layers.length - 1) return;
    final item = layers.removeAt(index);
    layers.insert(index + 1, item);
  }

  void moveTextDown(int index) {
    if (index == 0) return;
    final item = layers.removeAt(index);
    layers.insert(index - 1, item);
  }

  /// 🔄 REORDER IMAGE
  void moveImageUp(int index) {
    if (index == imageLayers.length - 1) return;
    final item = imageLayers.removeAt(index);
    imageLayers.insert(index + 1, item);
  }

  void moveImageDown(int index) {
    if (index == 0) return;
    final item = imageLayers.removeAt(index);
    imageLayers.insert(index - 1, item);
  }

  /// ✏️ RENAME
  void renameTextLayer(int index, String name) {
    layers[index].name = name;
    layers.refresh();
  }

  void renameImageLayer(int index, String name) {
    imageLayers[index].name = name;
    imageLayers.refresh();
  }

  /// FONT SIZE
  void updateFontSize(double size) {
    if (selectedIndex.value == -1) return;
    layers[selectedIndex.value].fontSize = size;
    layers.refresh();
  }

  /// BOLD
  void toggleBold() {
    if (selectedIndex.value == -1) return;

    final layer = layers[selectedIndex.value];

    layer.fontWeight = layer.fontWeight == FontWeight.bold
        ? FontWeight.normal
        : FontWeight.bold;

    layers.refresh();
  }

  /// ITALIC
  void toggleItalic() {
    if (selectedIndex.value == -1) return;

    final layer = layers[selectedIndex.value];

    layer.fontStyle = layer.fontStyle == FontStyle.italic
        ? FontStyle.normal
        : FontStyle.italic;

    layers.refresh();
  }

  /// ALIGN
  void setAlign(TextAlign align) {
    if (selectedIndex.value == -1) return;

    layers[selectedIndex.value].textAlign = align;
    layers.refresh();
  }

  /// STROKE
  void updateStroke(double width) {
    if (selectedIndex.value == -1) return;

    layers[selectedIndex.value].strokeWidth = width;
    layers.refresh();
  }

  /// SHADOW
  void toggleShadow() {
    if (selectedIndex.value == -1) return;

    layers[selectedIndex.value].hasShadow =
        !layers[selectedIndex.value].hasShadow;

    layers.refresh();
  }

  void openLayersPanel() {
    Get.bottomSheet(
      Container(
        height: Get.height * 0.5,
        decoration: const BoxDecoration(
          color: Color(0xff0B1026),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: const Padding(padding: EdgeInsets.all(10), child: LayersPanel()),
      ),
    );
  }

  void saveImageLayer() {
    /// just unselect
    selectedImageIndex.value = -1;
    showImageControls.value = false;

    /// 🔥 IMPORTANT RESET
    isFullImageMode.value = false;
  }

  void selectImage(int index) {
    selectedImageIndex.value = index;
    showImageControls.value = true;
  }

  void deleteImage() {
    if (selectedImageIndex.value == -1) return;

    imageLayers.removeAt(selectedImageIndex.value);

    /// 🔥 RESET EVERYTHING
    selectedImageIndex.value = -1;
    showImageControls.value = false;
    isFullImageMode.value = false;
  }

  void increaseImageSize() {
    if (selectedImageIndex.value == -1) return;

    imageLayers[selectedImageIndex.value].scale += 0.1;
    imageLayers.refresh();
  }

  void decreaseImageSize() {
    if (selectedImageIndex.value == -1) return;

    imageLayers[selectedImageIndex.value].scale -= 0.1;
    imageLayers.refresh();
  }

  void applyImageToShirt() {
    if (selectedImageIndex.value != -1) {
      isFullImageMode.value = true;
    }
  }

  void resetImageMode() {
    isFullImageMode.value = false;
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      /// 🔥 RESET OLD STATE FIRST
      isFullImageMode.value = false;

      imageLayers.add(
        ImageLayer(
          image: File(picked.path),
          position: const Offset(100, 100),
          scale: 1,
          rotation: 0,
        ),
      );

      selectedImageIndex.value = imageLayers.length - 1;
      showImageControls.value = true;
    }
  }

  void updateImagePosition(int index, Offset newPos) {
    imageLayers[index].position = newPos;
    imageLayers.refresh();
  }

  void updateImageTransform(int index, double scale, double rotation) {
    imageLayers[index].scale = scale;
    imageLayers[index].rotation = rotation;
    imageLayers.refresh();
  }

  void changeColor(Color color) {
    shirtColor.value = color;
  }

  RxList<DesignLayer> layers = <DesignLayer>[].obs;

  RxInt selectedIndex = (-1).obs;

  /// 🔥 INPUT FIELD CONTROL
  RxBool showTextField = false.obs;

  /// ➕ ADD TEXT
  void addText() {
    layers.add(
      DesignLayer(
        id: Random().toString(),
        position: const Offset(120, 120),
        text: "YOUR TEXT",
      ),
    );

    selectedIndex.value = layers.length - 1;

    /// 🔥 EDIT MODE ON
    isEditingText.value = true;
    showTextField.value = true;
  }

  void doneEditingText() {
    /// 🔥 EXIT EDIT MODE
    isEditingText.value = false;
    showTextField.value = false;

    /// 🔥 UNSELECT TEXT (IMPORTANT)
    selectedIndex.value = -1;
  }

  void openColorPicker(BuildContext context) {
    Get.bottomSheet(
      SafeArea(
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.75,
          ),
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Color(0xff0B1026),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Pick Color",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),

                const SizedBox(height: 20),

                /// 🎨 COLOR PICKER (REAL TIME)
                Obx(() {
                  return ColorPicker(
                    pickerColor: selectedIndex.value != -1
                        ? layers[selectedIndex.value].color
                        : shirtColor.value,

                    onColorChanged: (color) {
                      if (selectedIndex.value != -1) {
                        updateTextColor(color);
                      } else {
                        changeColor(color);
                      }
                    },

                    enableAlpha: false,
                    displayThumbColor: true,
                  );
                }),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// SELECT
  void selectLayer(int index) {
    selectedIndex.value = index;

    /// 🔥 EDIT MODE ON AGAIN
    isEditingText.value = true;
    showTextField.value = true;
  }

  /// MOVE
  void updatePosition(int index, Offset pos) {
    layers[index].position = pos;
    layers.refresh();
  }

  /// SCALE
  void increaseSize() {
    if (selectedIndex.value == -1) return;
    layers[selectedIndex.value].scale += 0.1;
    layers.refresh();
  }

  void decreaseSize() {
    if (selectedIndex.value == -1) return;
    layers[selectedIndex.value].scale -= 0.1;
    layers.refresh();
  }

  /// ROTATE
  void updateTransform(int index, double scale, double rotation) {
    layers[index].scale = scale;
    layers[index].rotation = rotation;
    layers.refresh();
  }

  /// TEXT UPDATE
  void updateText(String value) {
    if (selectedIndex.value == -1) return;
    layers[selectedIndex.value].text = value;
    layers.refresh();
  }

  /// TEXT COLOR
  void updateTextColor(Color color) {
    if (selectedIndex.value == -1) return;
    layers[selectedIndex.value].color = color;
    layers.refresh();
  }

  /// ❌ HIDE INPUT
  void closeTextField() {
    showTextField.value = false;
  }

  /// 🗑 DELETE
  void deleteLayer() {
    if (selectedIndex.value == -1) return;

    layers.removeAt(selectedIndex.value);
    selectedIndex.value = -1;
    showTextField.value = false;
  }

  @override
  void onInit() {
    super.onInit();

    /// 🔥 SAFETY RESET
    isSavingDesign.value = false;
    isSavingDraft.value = false;

    if (Get.arguments != null) {
      selectedShirt.value = Get.arguments["shirtImage"] ?? "";
    }
  }
}
