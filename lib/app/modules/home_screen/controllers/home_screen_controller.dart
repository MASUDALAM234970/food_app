

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
class HomeScreenController extends GetxController {
  // current tab index
  final index = 2.obs;

  // optional: pages (replace with your real widgets)
  final pages = [
    Center(child: Text('Home')),
    Center(child: Text('Search')),
    Center(child: Text('Favorites')),
    Center(child: Text('Settings')),
    Center(child: Text('Profile')),
  ];

  void onTabChanged(int i) => index.value = i;
}
