
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../controllers/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildCategories(HomeScreenController c) {
  return SizedBox(
    height: 40,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: c.categories.length,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        return Obx(() {
          final isSelected = c.selectedCategoryIndex.value == index;

          return GestureDetector(
            onTap: () => c.selectCategory(index),
            child: Container(
              // height: 50.h,
              margin: const EdgeInsets.only(right: 15),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFEF2A39) : Colors.grey[200],
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Center(
                child: Text(
                  c.categories[index],
                  style: GoogleFonts.inter().copyWith(
                    color: isSelected ? Colors.white : Colors.grey[700],
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        });
      },
    ),
  );
}