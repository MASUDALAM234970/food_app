import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/food_item.dart';
import '../controllers/home_screen_controller.dart';
import '../views/FoodDetailsScreen.dart';
import 'foodcard_widget.dart';


Widget buildFoodGrid(HomeScreenController controller) {
  return Expanded(
    child: Obx(
          () => GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: controller.filteredItems.length,
        itemBuilder: (context, index) {
          final item = controller.filteredItems[index];
          return GestureDetector(
            onTap: () {
              // Navigate to FoodDetailsScreen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FoodDetailsScreen(
                    item: item,
                    controller: controller,
                  ),
                ),
              );
            },
            child: buildFoodCard(item, controller),
          );
        },
      ),
    ),
  );
}