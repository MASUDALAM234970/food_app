import 'package:get/get.dart';

import 'package:flutter/material.dart';
import '../../../routes/app_pages.dart';
import '../controllers/home_screen_controller.dart';
import 'foodcard_widget.dart'; // where Routes/_Paths live

Widget buildFoodGrid(HomeScreenController controller) {
  return Expanded(
    child: Obx(() => GridView.builder(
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
            Get.toNamed(
              Routes.FOODDETAILS_SCREEEN,
              arguments: {'id': item.id},
            );

          },
          child: buildFoodCard(item, controller),
        );
      },
    )),
  );
}
