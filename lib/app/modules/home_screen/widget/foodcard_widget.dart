import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/food_item.dart';
import '../controllers/home_screen_controller.dart';

Widget buildFoodCard(FoodItem item, HomeScreenController controller) {
  return SizedBox(
    child: Container(
      decoration: BoxDecoration(
        
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Food Image
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              // child: Center(child: Text(item.image, style: const TextStyle(fontSize: 60))),
              child: Center(
                child: Image.asset(
                  item.image, // Replace with your image path or URL
                  width: 120.w,
                  height: 121.h,
                  //  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Food Details
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: GoogleFonts.roboto(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF3C2F2F),
                    fontSize: 16.sp,
                  ),

                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  item.description,
                  style: GoogleFonts.roboto(
                    fontWeight: FontWeight.normal,
                    color: const Color(0xFF3C2F2F),
                    fontSize: 14.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ImageIcon(
                          const AssetImage('assets/navigationbar/star.png'),
                          size: 16.sp,
                          color: const Color(0xFFFF9633), // <-- Correct
                        ),

                        const SizedBox(width: 4),
                        Text(
                          item.rating.toString(),
                          style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                    ),

                    GestureDetector(
                      onTap: () => controller.toggleFavorite(item.id),
                      child: ImageIcon(
                        // Use the ternary operator to conditionally load the correct image
                        AssetImage(item.isFavorite ? 'assets/navigationbar/heart.png' : 'assets/navigationbar/heart12.png'),
                        size: 20.sp,
                        color: item.isFavorite ? Colors.red : const Color(0xFFCCCCCC), // Red when favorite, light gray when not
                      ),
                    ),

                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}