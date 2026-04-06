import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fourd_app/app/modules/cart_page/controllers/cart_page_controller.dart';
import 'package:get/get.dart';

class UploadLogoCard extends GetView<CartPageController> {
  const UploadLogoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final hasImages = controller.uploadedImages.isNotEmpty;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xff141A3A), Color(0xff1B2250)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.6),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔥 HEADER
            Row(
              children: const [
                Icon(Icons.image_rounded, color: Colors.white70),
                SizedBox(width: 6),
                Text(
                  "Upload Your Logo",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// 🔥 UPLOAD BOX (PREMIUM)
            GestureDetector(
              onTap: controller.pickImages,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),

                  /// 🔥 GRADIENT BORDER EFFECT
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
                  ),
                ),

                child: Container(
                  margin: const EdgeInsets.all(1.5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0xff0B1026),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cloud_upload_rounded,
                          color: hasImages
                              ? Colors.greenAccent
                              : Colors.white70,
                          size: 28,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          hasImages
                              ? "Add More Logos"
                              : "Tap to Upload Logo",
                          style: TextStyle(
                            color: hasImages
                                ? Colors.greenAccent
                                : Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Max 3 images",
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            /// 🔥 PREVIEW IMAGES (TABAAHI)
            if (hasImages)
              SizedBox(
                height: 95,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.uploadedImages.length,
                  itemBuilder: (context, index) {
                    final file = controller.uploadedImages[index];

                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Stack(
                        children: [
                          /// IMAGE
                          Container(
                            width: 85,
                            height: 85,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              image: DecorationImage(
                                image: FileImage(file),
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.5),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                          ),

                          /// 🔥 REMOVE BUTTON (GLOW)
                          Positioned(
                            top: -2,
                            right: -2,
                            child: GestureDetector(
                              onTap: () => controller.removeImage(index),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xffFF4D4D),
                                      Color(0xffFF0000),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.red.withOpacity(0.6),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      );
    });
  }
}