import 'package:food_app/app/data/models/food_item.dart';
import 'package:food_app/app/modules/food_details/bindings/food_details_binding.dart';
import 'package:food_app/app/modules/home_screen/bindings/home_screen_binding.dart';
import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:food_app/app/modules/home_screen/views/home_screen_view.dart';
import 'package:food_app/app/modules/product_screen/bindings/product_screen_bindings.dart';
import 'package:food_app/app/modules/product_screen/views/product_screen_views.dart';
import 'package:food_app/app/modules/profile_screen/bindings/profile_screen_binding.dart';
import 'package:food_app/app/modules/profile_screen/views/profile_screen_views.dart';
import 'package:get/get.dart';

import '../modules/chatboat_screen/bindings/chat_screen_binding.dart';
import '../modules/chatboat_screen/views/chat_screen_views.dart';
import '../modules/food_details/views/FoodDetailsScreen.dart';
import '../modules/home_screen/views/bottomnavbar_view.dart';
import '../modules/product_screen/views/payment_screen_views.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    //authentication section
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.FOODDETAILS_SCREEEN, // keep same key you used in Get.toNamed
      page: () => FoodDetailsScreen(),
      binding: FoodDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCTDETAILS_SCREEEN,

      page: () => ProductScreenViews(),
      binding: ProductScreenBindings(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NAVBAR,
      page: () => const BottomnavbarView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_SCREEN,
      page: () => PaymentScreenViews(),
      binding: ProductScreenBindings(),
    ),
    GetPage(
      name: _Paths.PROFILE_SCREEN,
      page: () => ProfileScreenViews(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.CUSTOMER_SUPPORT,
      page: () => CustomerSupportView(),
      binding: CustomerSupportBinding(),
    ),
  ];
}
