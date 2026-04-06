import 'dart:io';
import 'package:get/get.dart';
import '../../../services/design_service.dart';

class DraftDesignsController extends GetxController {
  RxList<File> draftFiles = <File>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDrafts();
  }

  Future<void> loadDrafts() async {
    final files = await DesignService.loadDesigns();

    draftFiles.value = files
        .whereType<File>()
        .where((f) => f.path.contains("draft_"))
        .toList();
  }
}