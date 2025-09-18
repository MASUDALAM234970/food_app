import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:get/get.dart';

import '../../product_screen/controllers/product_screen_cotrollers.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeScreenController>(() => HomeScreenController());
    Get.lazyPut<ProductScreenController>(() => ProductScreenController());
  }
}
