import 'package:flutter/material.dart';
import 'package:food_app/app/modules/product_screen/views/product_screen_views.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/models/food_item.dart';

class HomeScreenController extends GetxController {
  // current tab index
  final index = 2.obs;

  // optional: pages (replace with your real widgets)
  final pages = [
    //HomePage(),
  //  SearchPage(),
   // FavoritesPage(),
   // SettingsPage(),
   // ProfilePage(),
    ProductScreenViews(),
  ];

  void onTabChanged(int i) => index.value = i ;



  var selectedNavIndex = 0.obs;
  var selectedCategoryIndex = 0.obs;
  var searchText = ''.obs;
  var isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadFoodItems();
    filterItems();
    categories();
  }

  final categories = ['All', 'Combos', 'Sliders', 'Classic'].obs;
  final foodItems = <FoodItem>[].obs;
  final filteredItems = <FoodItem>[].obs;

  //get items => null;

  void loadFoodItems() {
    foodItems.assignAll([
      FoodItem(
        id: '1',
        name: 'Chee',
        description:
            "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection ",
        image: 'assets/food_icon/1.png',
        rating: 4.9,
        price: 12.99,

        category: 'Classic',
        deliveryTime: 15, // in minutes
      ),
      FoodItem(
        id: '2',
        name: 'Hamburger',
        description:
            'Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ',
        image: 'assets/food_icon/2.png',
        rating: 4.8,
        price: 10.99,
        category: 'Sliders',
        deliveryTime: 15,
      ),
      FoodItem(
        id: '3',
        name: 'Hamburger',
        description: 'Chicken Burger',
        image: 'assets/food_icon/3.png',
        rating: 4.6,
        price: 11.99,
        category: 'Classic',
        deliveryTime: 15,
      ),
      FoodItem(
        id: '4',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/4.png',
        rating: 4.5,
        price: 13.99,
        category: 'Combos',
        deliveryTime: 15,
      ),
      FoodItem(
        id: '5',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/3.png',
        rating: 4.5,
        price: 13.99,
        category: 'Classic',
        deliveryTime: 15,
      ),
      FoodItem(
        id: '5',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/1.png',
        rating: 4.5,
        price: 13.99,
        category: 'Classic',
        deliveryTime: 15,
      ),
    ]);
  }

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
    filterItems();
  }

  void selectNavItem(int index) {
    selectedNavIndex.value = index;
    print('Selected nav item: $index');
  }

  void updateSearchText(String text) {
    searchText.value = text;
    isSearching.value = text.isNotEmpty;
    filterItems();
  }

  void filterItems() {
    String selectedCategory = categories[selectedCategoryIndex.value];

    if (selectedCategory == 'All' && searchText.value.isEmpty) {
      filteredItems.assignAll(foodItems);
    } else {
      filteredItems.assignAll(
        foodItems.where((item) {
          bool categoryMatch =
              selectedCategory == 'All' || item.category == selectedCategory;
          bool searchMatch =
              searchText.value.isEmpty ||
              item.name.toLowerCase().contains(
                searchText.value.toLowerCase(),
              ) ||
              item.description.toLowerCase().contains(
                searchText.value.toLowerCase(),
              );
          return categoryMatch && searchMatch;
        }),
      );
    }
  }

  void toggleFavorite(String itemId) {
    int index = foodItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      foodItems[index].isFavorite = !foodItems[index].isFavorite;
      foodItems.refresh();
      filterItems();
    }
  }
}
