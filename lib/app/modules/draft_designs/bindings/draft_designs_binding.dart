import 'package:get/get.dart';

import '../controllers/draft_designs_controller.dart';

class DraftDesignsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DraftDesignsController>(
      () => DraftDesignsController(),
    );
  }
}
