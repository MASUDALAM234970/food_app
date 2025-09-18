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

              Toppin(controller: controller),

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


              sideoption(controller: controller),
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




