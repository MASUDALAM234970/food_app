

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/models/food_item.dart';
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


  void loadFoodItems() {
    foodItems.assignAll([
      FoodItem(
        id: '1',
        name: 'Chee',
        description: "Wendy's Burger",
        image: 'assets/food_icon/1.png',
        rating: 4.9,
        price: 12.99,
        category: 'Classic',
      ),
      FoodItem(
        id: '2',
        name: 'Hamburger',
        description: 'Veggie Burger',
        image: 'assets/food_icon/2.png',
        rating: 4.8,
        price: 10.99,
        category: 'Sliders',
      ),
      FoodItem(
        id: '3',
        name: 'Hamburger',
        description: 'Chicken Burger',
        image: 'assets/food_icon/3.png',
        rating: 4.6,
        price: 11.99,
        category: 'Classic',
      ),
      FoodItem(
        id: '4',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/4.png',
        rating: 4.5,
        price: 13.99,
        category: 'Combos',
      ),
      FoodItem(
        id: '5',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/3.png',
        rating: 4.5,
        price: 13.99,
        category: 'Classic',
      ),
      FoodItem(
        id: '5',
        name: 'Hamburger',
        description: 'Fried Chicken Burger',
        image: 'assets/food_icon/1.png',
        rating: 4.5,
        price: 13.99,
        category: 'Classic',
      ),
    ]);
  }

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
    filterItems();
  }

  void selectNavItem(int index) {
    selectedNavIndex.value = index;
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
      filteredItems.assignAll(foodItems.where((item) {
        bool categoryMatch = selectedCategory == 'All' || item.category == selectedCategory;
        bool searchMatch = searchText.value.isEmpty ||
            item.name.toLowerCase().contains(searchText.value.toLowerCase()) ||
            item.description.toLowerCase().contains(searchText.value.toLowerCase());
        return categoryMatch && searchMatch;
      }));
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
