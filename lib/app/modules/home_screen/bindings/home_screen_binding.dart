import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:food_app/app/modules/profile_screen/controllers/profile_screen_controlle.dart';
import 'package:get/get.dart';

import '../../chatboat_screen/controllers/chat_screen_cotrollers.dart';
import '../../product_screen/controllers/product_screen_cotrollers.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeScreenController>(() => HomeScreenController());
    Get.lazyPut<ProductScreenController>(() => ProductScreenController());
    Get.lazyPut<ProfileScreenController>(() => ProfileScreenController());
    Get.lazyPut<CustomerSupportController>(() => CustomerSupportController());
  }
}
