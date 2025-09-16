import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/models/food_item.dart';
import '../controllers/food_details_controllers.dart';

/// Uses controller from GetX and the item stored in it.
/// If you prefer passing an item, see the alt version below.
Widget buildPriceOrderSection(FoodItem item) {
  final controller = Get.find<FoodDetailController>(); // 👈 get the controller

  return Obx(() {
    final currentItem = controller.item.value; // avoid shadowing param
    if (currentItem == null) {
      return SizedBox(
        height: 48.h,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return Row(
      children: [
        // Price chip
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFFE53E3E),
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1AE53E3E),
                blurRadius: 10,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Text(
            '\$${controller.calculateTotalPrice(currentItem.price).toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),

        SizedBox(width: 14.w),

        // Big dark ORDER button
        Expanded(
          child: SizedBox(
            height: 48.h,
            child: ElevatedButton(
              onPressed: () => controller.orderNow(currentItem),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3C2F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
                elevation: 3,
                shadowColor: const Color(0x22000000),
              ),
              child: Text(
                'ORDER NOW',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: .5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  });
}
