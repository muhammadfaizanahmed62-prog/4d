import 'package:get/get.dart';

class MyOrdersController extends GetxController {
  RxList orders = [].obs;

  @override
  void onInit() {
    super.onInit();

    orders.value = [];
  }
}
