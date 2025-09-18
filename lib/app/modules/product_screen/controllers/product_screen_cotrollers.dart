// controllers/burger_customization_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/product_item.dart';
import '../../../routes/app_pages.dart';
class ProductScreenController extends GetxController {
  // Observables
  RxDouble spicyLevel = 0.8.obs;
  RxInt portion = 2.obs;
  RxList<ToppingModel> toppings = <ToppingModel>[].obs;
  RxList<SideOptionModel> sideOptions = <SideOptionModel>[].obs;
  RxDouble basePrice = 12.49.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeToppings();
    _initializeSideOptions();
  }

  void _initializeToppings() {
    toppings.addAll([
      ToppingModel(name: 'Tomato', image: 'assets/icons/tomoto.png',  isSelected: true),
      ToppingModel(name: 'Onions', image: 'assets/icons/12.png',  isSelected: true),
      ToppingModel(name: 'Pickles', image: 'assets/icons/13.png', isSelected: true),
      ToppingModel(name: 'Bacons', image: 'assets/icons/14.png',  isSelected: true),
    ]);
  }

  void _initializeSideOptions() {
    sideOptions.addAll([
      SideOptionModel(name: 'Fries', image: 'assets/icons/21.png', price: 2.5, isSelected: true),
      SideOptionModel(name: 'Coleslaw', image: 'assets/icons/22.png', price: 1.8, isSelected: true),
      SideOptionModel(name: 'Salad', image: 'assets/icons/23.png', price: 2.0, isSelected: true),
      SideOptionModel(name: 'Onion', image: 'assets/icons/24.png', price: 0.8, isSelected: true),
    ]);
  }

  // Getters
  String get spicyLabel {
    if (spicyLevel.value <= 0.3) return 'Mild';
    if (spicyLevel.value <= 0.7) return 'Medium';
    return 'Hot';
  }

  double get totalPrice {
    double total = basePrice.value * portion.value;

    // Add toppings price
    for (var topping in toppings) {
      if (topping.isSelected) {
      //  total += topping.price * portion.value;
      }
    }

    // Add side options price
    for (var side in sideOptions) {
      if (side.isSelected) {
        total += side.price * portion.value;
      }
    }

    return total;
  }

  // Actions
  void updateSpicyLevel(double value) {
    spicyLevel.value = value;
  }

  void increasePortion() {
    portion.value++;
  }

  void decreasePortion() {
    if (portion.value > 1) {
      portion.value--;
    }
  }

  void toggleTopping(int index) {
    toppings[index].isSelected = !toppings[index].isSelected;
    toppings.refresh();
  }

  void toggleSideOption(int index) {
    sideOptions[index].isSelected = !sideOptions[index].isSelected;
    sideOptions.refresh();
  }

  void orderNow() {
    // Get.snackbar(
    //
    //   'Order Placed!',
    //   'Your burger has been ordered for \$${totalPrice.toStringAsFixed(2)}',
    //   backgroundColor: const Color(0xFFE53E3E),
    //   colorText: Colors.white,
    //   snackPosition: SnackPosition.BOTTOM,
    // );
   // Get.toNamed(Routes.HOME_SCREEN);
    Get.toNamed(Routes.PAYMENT_SCREEN);



  }
}

