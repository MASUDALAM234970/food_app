
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../data/models/food_item.dart';
import '../../home_screen/controllers/home_screen_controller.dart';
import 'package:flutter/material.dart';

class FoodDetailController extends GetxController {
  final item = Rxn<FoodItem>();

  final RxDouble spicyLevel = 0.5.obs;
  final RxInt portion = 2.obs;

  double calculateTotalPrice(double unitPrice) => unitPrice * portion.value;

  String get spicyLabel {
    final v = spicyLevel.value;
    if (v <= 0.53) return 'Mild';
//  if (v <= 0.66) return 'Medium';
    return 'Hot';
  }

  void updateSpicyLevel(double v) => spicyLevel.value = v;
  void increasePortion() { if (portion.value < 10) portion.value++; }
  void decreasePortion() { if (portion.value > 1) portion.value--; }

  void orderNow(FoodItem i) {
    Get.snackbar('Order Placed',
        'Your order for ${portion.value} portion(s) at ${spicyLabel.toLowerCase()} spice level has been placed!',
        backgroundColor: Colors.green, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
  }
  @override
  void onInit() {
    super.onInit();
    final args = (Get.arguments ?? const {}) as Map;
    final id = args['id']?.toString();
    if (id == null) return;

    final home = Get.find<HomeScreenController>();
    item.value = home. foodItems.firstWhere(
          (e) => e.id.toString() == id,
      orElse: () => home.filteredItems.firstWhere(
            (e) => e.id.toString() == id,
      ),
    );
  }
}
