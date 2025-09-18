import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:food_app/app/modules/product_screen/controllers/product_screen_cotrollers.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/product_item.dart';
import '../widget/oderpayment.dart';
import '../widget/portion.dart';
import '../widget/rowburgarandimage.dart';
import '../widget/sideoption.dart';
import '../widget/toppings.dart';

class Item {
  final String imagePath;
  final String name;

  Item(this.imagePath, this.name);
}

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
      body: SizedBox(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.h),
              // Burger Image and Customization Text
              rowburgarandimage(controller: controller),

              SizedBox(height: 1.h),
              // Toppings Section
              Text(
                'Toppings',
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 5.h),

              SizedBox(
                height: 100.h,
                child: Obx(() {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.toppings.length,
                    itemBuilder: (context, index) {
                      var top = controller.toppings[index];
                      return SizedBox(
                        width: 150.w,
                        child: GestureDetector(
                          onTap: () => controller.toggleTopping(index),
                          // Toggle selection
                          child: Column(
                            children: [
                              Container(
                                width: 150.w,
                                margin: EdgeInsets.symmetric(horizontal: 8.w),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  image: DecorationImage(
                                    image: AssetImage(top.image),
                                  ),
                                ),
                              ),
                              Container(
                                width: 150.w,
                                height: 50.h,
                                margin: EdgeInsets.symmetric(horizontal: 8.w),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  // Update UI on selection
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          top.name,
                                          style: GoogleFonts.roboto(
                                            fontSize: 12.sp,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          '+',
                                          style: GoogleFonts.roboto(
                                            fontSize: 18.sp,
                                            color: Colors.red,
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
                    },
                  );
                }),
              ),

              SizedBox(height: 0.h),
              // Side Options Section
              Text(
                'Side options',
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                height: 100.h,
                child: Obx(() {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.sideOptions.length,
                    itemBuilder: (context, index) {
                      var side = controller.sideOptions[index];
                      return SizedBox(
                        width: 150.w,
                        child: GestureDetector(
                          onTap: () => controller.toggleSideOption(index),
                          // Toggle selection
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8.w),
                            decoration: BoxDecoration(
                              color: side.isSelected
                                  ? Colors.grey[200]
                                  : Colors.white, // Update UI on selection
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  side.image,
                                  // This will display the image from the path in `top.image`
                                  height: 65.h,
                                  // Adjust the height as per your requirement
                                  width: 65.w,
                                  // Adjust the width as per your requirement
                                  fit: BoxFit
                                      .cover, // You can change BoxFit based on your layout needs
                                ),

                                SizedBox(height: 2.h),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      side.name,
                                      style: GoogleFonts.roboto(
                                        fontSize: 12.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '+',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              SizedBox(height: 2.h),
              // Total and Order Button
              const Spacer(),
              oderpayment(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
