import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:food_app/app/modules/product_screen/controllers/product_screen_cotrollers.dart';

import '../../../data/models/product_item.dart';

class ProductScreenViews extends GetView<ProductScreenController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Match dark background
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: Get.back, // GetX-consistent back
        ),
        actions: [
          IconButton(
            icon: const ImageIcon(
              AssetImage('assets/navigationbar/search.png'),
              size: 20,
              color: Color(0xff3C2F2F),
            ),
            onPressed: () {
              // TODO: search action
            },
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 10.h),
              // Burger Image and Customization Text
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/pngwing 12.png',
                    height: 150.h,
                    width: 150.w,
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Customize Your Burger to Your Tastes. Ultimate Experience',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        // Spicy Slider
                            Text("data"),
                            Text("data")
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              // Toppings Section
              Text(
                'Toppings',
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10.h),
              Obx(
                    () => Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,
                  children: controller.toppings.asMap().entries.map((entry) {
                    int index = entry.key;
                    ToppingModel topping = entry.value;
                    return GestureDetector(
                      onTap: () => controller.toggleTopping(index),
                      child: Container(
                        width: 70.w,
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: topping.isSelected
                              ? Colors.grey[800]
                              : Colors.grey[900],
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              topping.image,
                              style: TextStyle(fontSize: 24.sp),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              topping.name,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.white,
                              ),
                            ),
                            if (topping.isSelected)
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 16.sp,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 20.h),
              // Side Options Section
              Text(
                'Side options',
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10.h),
              Obx(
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
                          color: side.isSelected
                              ? Colors.grey[800]
                              : Colors.grey[900],
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              side.image,
                              style: TextStyle(fontSize: 24.sp),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              side.name,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.white,
                              ),
                            ),
                            if (side.isSelected)
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 16.sp,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 20.h),
              // Total and Order Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey,
                        ),
                      ),
                      Obx(
                            () => Text(
                          '\$${controller.totalPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFE53E3E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: controller.orderNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE53E3E),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 12.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'ORDER NOW',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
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
    );
  }


}


