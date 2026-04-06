import 'package:get/get.dart';

class CustomDesignsController extends GetxController {
  RxList designs = [].obs;

  @override
  void onInit() {
    super.onInit();

    designs.value = [];
  }
}
