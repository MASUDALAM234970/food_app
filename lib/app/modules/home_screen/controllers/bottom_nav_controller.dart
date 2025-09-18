import 'package:get/get.dart';
import 'package:food_app/app/modules/home_screen/views/home_screen_view.dart';
import 'package:flutter/material.dart';

import '../../product_screen/views/product_screen_views.dart';

class BottomNavController extends GetxController {
  // Reactive index tracking
  var index = 0.obs;

  // Screens to navigate between (HomeScreenView as first screen)
  final screens = [
    HomeScreenView(),
    const Center(child: Text("Person")),
    ProductScreenViews(),
    const Center(child: Text("Messages")),
    const Center(child: Text("Favorites")),
  ];

  void changeIndex(int i) {
    index.value = i;
  }
}
