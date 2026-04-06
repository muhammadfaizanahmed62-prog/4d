import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/address_card.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/options_card.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/payment_card.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/product_card.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/proceed_button.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/summary_card.dart';
import 'package:fourd_app/app/modules/cart_page/widgets/upload_logo_card.dart';
import 'package:fourd_app/app/modules/register_screen/widgets/wrap_refresh_indicator.dart';
import 'package:get/get.dart';
import '../controllers/cart_page_controller.dart';

class CartPageView extends GetView<CartPageController> {
  const CartPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: WarpIndicator(
        onRefresh: controller.refreshHome,

        /// 🌌 SKY COLOR (DYNAMIC)
        skyColor: Theme.of(context).scaffoldBackgroundColor,

        starsCount: 40,

        /// ⭐ STARS COLOR (DYNAMIC)
        starColorGetter: (index) {
          if (isDark) {
            return index % 2 == 0
                ? const Color(0xff4A5BFF)
                : const Color(0xff7A8BFF);
          } else {
            return index % 2 == 0
                ? Colors.blue.shade300
                : Colors.purple.shade200;
          }
        },

        /// 🔥 MAIN CONTENT
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          children: [
            SizedBox(height: 10.h),

            /// 🔥 TITLE
            Text(
              "Add to Cart",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),

            SizedBox(height: 20.h),

            /// 📍 ADDRESS
            const AddressCard(),

            SizedBox(height: 14.h),

            /// 🛍 PRODUCT
            const ProductCard(),

            SizedBox(height: 14.h),

            /// 🖼 UPLOAD LOGO
            const UploadLogoCard(),

            SizedBox(height: 14.h),

            /// ⚙️ OPTIONS
            const OptionsCard(),

            SizedBox(height: 14.h),

            /// 💳 PAYMENT
            const PaymentCard(),

            SizedBox(height: 14.h),

            /// 💰 SUMMARY
            const SummaryCard(),

            SizedBox(height: 20.h),

            /// 🚀 PROCEED
            const ProceedButton(),

            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}