import 'package:get/get.dart';

import '../modules/about_app/bindings/about_app_binding.dart';
import '../modules/about_app/views/about_app_view.dart';
import '../modules/account_page/bindings/account_page_binding.dart';
import '../modules/account_page/views/account_page_view.dart';
import '../modules/address_page/bindings/address_page_binding.dart';
import '../modules/address_page/views/address_page_view.dart';
import '../modules/cart_list/bindings/cart_list_binding.dart';
import '../modules/cart_list/views/cart_list_view.dart';
import '../modules/cart_page/bindings/cart_page_binding.dart';
import '../modules/cart_page/views/cart_page_view.dart';
import '../modules/categories_page/bindings/categories_page_binding.dart';
import '../modules/categories_page/views/categories_page_view.dart';
import '../modules/custom_designs/bindings/custom_designs_binding.dart';
import '../modules/custom_designs/views/custom_designs_view.dart';
import '../modules/customizer_page/bindings/customizer_page_binding.dart';
import '../modules/customizer_page/views/customizer_page_view.dart';
import '../modules/draft_designs/bindings/draft_designs_binding.dart';
import '../modules/draft_designs/views/draft_designs_view.dart';
import '../modules/edit_profile_page/bindings/edit_profile_page_binding.dart';
import '../modules/edit_profile_page/views/edit_profile_page_view.dart';
import '../modules/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/forgot_password/views/forgot_password_sent.dart';
import '../modules/forgot_password/views/forgot_password_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/hoodies/bindings/hoodies_binding.dart';
import '../modules/hoodies/views/hoodies_view.dart';
import '../modules/login_screen/bindings/login_screen_binding.dart';
import '../modules/login_screen/views/login_screen_view.dart';
import '../modules/main_home/bindings/main_home_binding.dart';
import '../modules/main_home/views/main_home_view.dart';
import '../modules/mugs/bindings/mugs_binding.dart';
import '../modules/mugs/views/mugs_view.dart';
import '../modules/my_orders/bindings/my_orders_binding.dart';
import '../modules/my_orders/views/my_orders_view.dart';
import '../modules/nav_home_main/bindings/nav_home_main_binding.dart';
import '../modules/nav_home_main/views/nav_home_main_view.dart';
import '../modules/notification_page/bindings/notification_page_binding.dart';
import '../modules/notification_page/views/notification_page_view.dart';
import '../modules/onboarding_screen/bindings/onboarding_screen_binding.dart';
import '../modules/onboarding_screen/views/onboarding_screen_view.dart';
import '../modules/register_address_screen/bindings/register_address_screen_binding.dart';
import '../modules/register_address_screen/views/register_address_screen_view.dart';
import '../modules/register_country_screen/bindings/register_country_screen_binding.dart';
import '../modules/register_country_screen/views/register_country_screen_view.dart';
import '../modules/register_email_screen/bindings/register_email_screen_binding.dart';
import '../modules/register_email_screen/views/register_email_screen_view.dart';
import '../modules/register_email_verify/bindings/register_email_verify_binding.dart';
import '../modules/register_email_verify/views/register_email_verify_view.dart';
import '../modules/register_name_screen/bindings/register_name_screen_binding.dart';
import '../modules/register_name_screen/views/register_name_screen_view.dart';
import '../modules/register_notification_screen/bindings/register_notification_screen_binding.dart';
import '../modules/register_notification_screen/views/register_notification_screen_view.dart';
import '../modules/register_password_screen/bindings/register_password_screen_binding.dart';
import '../modules/register_password_screen/views/register_password_screen_view.dart';
import '../modules/register_screen/bindings/register_screen_binding.dart';
import '../modules/register_screen/views/register_screen_view.dart';
import '../modules/saved_design/bindings/saved_design_binding.dart';
import '../modules/saved_design/views/saved_design_view.dart';
import '../modules/search_page/bindings/search_page_binding.dart';
import '../modules/search_page/views/search_page_view.dart';
import '../modules/shirts/bindings/shirts_binding.dart';
import '../modules/shirts/views/shirts_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/support/bindings/support_binding.dart';
import '../modules/support/views/support_view.dart';
import '../modules/wishlist/bindings/wishlist_binding.dart';
import '../modules/wishlist/views/wishlist_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING_SCREEN,
      page: () => const OnboardingScreenView(),
      binding: OnboardingScreenBinding(),
    ),
    GetPage(
      name: _Paths.MAIN_HOME,
      page: () => const MainHomeView(),
      binding: MainHomeBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_SCREEN,
      page: () => const RegisterScreenView(),
      binding: RegisterScreenBinding(),
    ),
    // GetPage(
    //   name: _Paths.REGISTER_OTP_SCREEN,
    //   page: () => RegisterOtpScreenView(),
    //   binding: RegisterOtpScreenBinding(),
    // ),
    GetPage(
      name: _Paths.REGISTER_NOTIFICATION_SCREEN,
      page: () => RegisterNotificationScreenView(),
      binding: RegisterNotificationScreenBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_COUNTRY_SCREEN,
      page: () => const RegisterCountryScreenView(),
      binding: RegisterCountryScreenBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_NAME_SCREEN,
      page: () => const RegisterNameScreenView(),
      binding: RegisterNameScreenBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_ADDRESS_SCREEN,
      page: () => RegisterAddressScreenView(),
      binding: RegisterAddressScreenBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_EMAIL_SCREEN,
      page: () => RegisterEmailScreenView(),
      binding: RegisterEmailScreenBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_EMAIL_VERIFY,
      page: () => const RegisterEmailVerifyView(),
      binding: RegisterEmailVerifyBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_PASSWORD_SCREEN,
      page: () => RegisterPasswordScreenView(),
      binding: RegisterPasswordScreenBinding(),
    ),
    GetPage(
      name: _Paths.NAV_HOME_MAIN,
      page: () => const NavHomeMainView(),
      binding: NavHomeMainBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORIES_PAGE,
      page: () => const CategoriesPageView(),
      binding: CategoriesPageBinding(),
    ),
    GetPage(
      name: _Paths.CART_PAGE,
      page: () => const CartPageView(),
      binding: CartPageBinding(),
    ),
    GetPage(
      name: _Paths.CUSTOMIZER_PAGE,
      page: () => const CustomizerPageView(),
      binding: CustomizerPageBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_PAGE,
      page: () => const AccountPageView(),
      binding: AccountPageBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE_PAGE,
      page: () => EditProfilePageView(),
      binding: EditProfilePageBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESS_PAGE,
      page: () => AddressPageView(),
      binding: AddressPageBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD_SENT,
      page: () => const ForgotPasswordSentView(),
      binding: ForgotPasswordSentBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_PAGE,
      page: () => const NotificationPageView(),
      binding: NotificationPageBinding(),
    ),
    GetPage(
      name: _Paths.CUSTOM_DESIGNS,
      page: () => const CustomDesignsView(),
      binding: CustomDesignsBinding(),
    ),
    GetPage(
      name: _Paths.MY_ORDERS,
      page: () => const MyOrdersView(),
      binding: MyOrdersBinding(),
    ),
    GetPage(
      name: _Paths.WISHLIST,
      page: () => const WishlistView(),
      binding: WishlistBinding(),
    ),
    GetPage(
      name: _Paths.SUPPORT,
      page: () => const SupportView(),
      binding: SupportBinding(),
    ),
    GetPage(
      name: _Paths.ABOUT_APP,
      page: () => const AboutAppView(),
      binding: AboutAppBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_PAGE,
      page: () => const SearchPageView(),
      binding: SearchPageBinding(),
    ),
    GetPage(
      name: _Paths.SHIRTS,
      page: () => const ShirtsView(),
      binding: ShirtsBinding(),
    ),
    GetPage(
      name: _Paths.HOODIES,
      page: () => const HoodiesView(),
      binding: HoodiesBinding(),
    ),
    GetPage(
      name: _Paths.MUGS,
      page: () => const MugsView(),
      binding: MugsBinding(),
    ),
    GetPage(
      name: _Paths.SAVED_DESIGN,
      page: () => const SavedDesignView(),
      binding: SavedDesignBinding(),
    ),
    GetPage(
      name: _Paths.DRAFT_DESIGNS,
      page: () => const DraftDesignsView(),
      binding: DraftDesignsBinding(),
    ),
    GetPage(
      name: _Paths.CART_LIST,
      page: () => const CartListView(),
      binding: CartListBinding(),
    ),
  ];
}
