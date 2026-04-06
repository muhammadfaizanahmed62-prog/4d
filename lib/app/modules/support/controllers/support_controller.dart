import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportController extends GetxController {
  /// FAQ LIST
  RxList faqs = [
    {
      "q": "How to place an order?",
      "a": "Select your design and proceed to checkout."
    },
    {
      "q": "How to track my order?",
      "a": "Go to My Orders and check status."
    },
    {
      "q": "Can I cancel my order?",
      "a": "Yes, before shipping."
    },
  ].obs;

  RxInt expandedIndex = (-1).obs;

  void toggleFAQ(int index) {
    if (expandedIndex.value == index) {
      expandedIndex.value = -1;
    } else {
      expandedIndex.value = index;
    }
  }

  /// CONTACT ACTIONS
  Future<void> callSupport() async {
    final Uri url = Uri.parse("tel:+923342111283");
    await launchUrl(url);
  }

  Future<void> openWhatsApp() async {
    final Uri url = Uri.parse("https://wa.me/923342111283");
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  Future<void> sendEmail() async {
    final Uri url = Uri.parse("mailto:muhammadfaizanahmed62@gmail.com");
    await launchUrl(url);
  }
}