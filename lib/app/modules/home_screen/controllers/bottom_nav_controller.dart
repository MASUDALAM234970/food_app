import 'package:get/get.dart';
import 'package:food_app/app/modules/home_screen/views/home_screen_view.dart';
import 'package:flutter/material.dart';

import '../../chatboat_screen/views/chat_screen_views.dart';
import '../../product_screen/views/product_screen_views.dart';
import '../../profile_screen/views/profile_screen_views.dart';

class BottomNavController extends GetxController {
  // Reactive index tracking
  var index = 0.obs;

  // Screens to navigate between (HomeScreenView as first screen)
  final screens = [
    HomeScreenView(),
    const Center(child: Text("Favorites")),

    ProductScreenViews(),
    CustomerSupportView(),
    ProfileScreenViews(),
  ];

  void changeIndex(int i) {
    index.value = i;
  }
}
