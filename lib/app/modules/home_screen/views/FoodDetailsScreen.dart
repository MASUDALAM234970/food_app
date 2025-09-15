import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/food_item.dart';
import '../controllers/home_screen_controller.dart';

class FoodDetailsScreen extends StatelessWidget {
  final FoodItem item;
  final HomeScreenController controller;

  const FoodDetailsScreen({
    super.key,
    required this.item,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Food Image
            Expanded(
              flex: 2,
              child: Center(
                child: Image.asset(
                  item.image,
                  width: 350.w,
                  height: 355.h,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // Details Section
            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ImageIcon(
                              const AssetImage('assets/navigationbar/star.png'),
                              size: 16.sp,
                              color: const Color(0xFFFF9633),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item.rating.toString(),
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w500,
                                fontSize: 16.sp,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '• ${item.deliveryTime} mins',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () => controller.toggleFavorite(item.id),
                          child: ImageIcon(
                            AssetImage(
                              item.isFavorite
                                  ? 'assets/navigationbar/heart.png'
                                  : 'assets/navigationbar/heart12.png',
                            ),
                            size: 20.sp,
                            color: item.isFavorite
                                ? Colors.red
                                : const Color(0xFFCCCCCC),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.name,
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF3C2F2F),
                        fontSize: 20.sp,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.description,
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.normal,
                        color: const Color(0xFF3C2F2F),
                        fontSize: 14.sp,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Spice Level
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Spicy',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                        Slider(
                          value: 0.5,
                          // Example value, adjust dynamically if needed
                          onChanged: (value) {},
                          activeColor: Colors.red,
                          inactiveColor: Colors.grey,
                          min: 0,
                          max: 1,
                          divisions: 2,
                          label: 'Mild',
                        ),
                        Text(
                          'Hot',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    // Portion
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Portion',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, color: Colors.red),
                              onPressed: () {},
                            ),
                            Text('2', style: TextStyle(fontSize: 16.sp)),
                            IconButton(
                              icon: const Icon(Icons.add, color: Colors.red),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Price and Order Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3C2F2F),
                            padding: EdgeInsets.symmetric(
                              horizontal: 40.w,
                              vertical: 12.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                          child: Text(
                            'ORDER NOW',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
