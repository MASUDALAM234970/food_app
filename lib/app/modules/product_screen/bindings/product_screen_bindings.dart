import 'package:food_app/app/modules/product_screen/controllers/product_screen_cotrollers.dart';
import 'package:get/get.dart';

class ProductScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductScreenController>(() => ProductScreenController());

  }
}
