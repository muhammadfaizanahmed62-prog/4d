import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../services/design_service.dart';

class SavedDesignController extends GetxController {
  RxList<QueryDocumentSnapshot> savedDesigns =
      <QueryDocumentSnapshot>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSaved();
  }

  Future<void> loadSaved() async {
    final docs = await DesignService.loadSavedDesigns();
    savedDesigns.value = docs;
  }

  Future<void> deleteDesign(String docId) async {
    await DesignService.deleteDesign(docId);
    loadSaved();
  }
}