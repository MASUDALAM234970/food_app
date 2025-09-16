import 'package:food_app/app/modules/food_details/controllers/food_details_controllers.dart';

import 'package:get/get.dart';

import '../../home_screen/controllers/home_screen_controller.dart';

class FoodDetailsBinding extends Bindings {
  @override
  void dependencies() {
    // Ensure HomeScreenController exists (fenix keeps it alive if disposed)
    Get.lazyPut<HomeScreenController>(() => HomeScreenController(), fenix: true);
    Get.lazyPut<FoodDetailController>(() => FoodDetailController());
  }
}
