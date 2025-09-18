import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../data/models/product_item.dart';
import '../controllers/product_screen_cotrollers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class sideoptions extends StatelessWidget {
  const sideoptions({super.key, required this.controller});

  final ProductScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Wrap(
        spacing: 10.w,
        runSpacing: 10.h,
        children: controller.sideOptions.asMap().entries.map((entry) {
          int index = entry.key;
          SideOptionModel side = entry.value;
          return GestureDetector(
            onTap: () => controller.toggleSideOption(index),
            child: Container(
              width: 70.w,
              height: 80.h,
              decoration: BoxDecoration(
                color: side.isSelected ? Colors.grey[800] : Colors.grey[900],
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(side.image, style: TextStyle(fontSize: 24.sp)),
                  SizedBox(height: 5.h),
                  Text(
                    side.name,
                    style: TextStyle(fontSize: 12.sp, color: Colors.white),
                  ),
                  if (side.isSelected)
                    Icon(Icons.check_circle, color: Colors.green, size: 16.sp),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
