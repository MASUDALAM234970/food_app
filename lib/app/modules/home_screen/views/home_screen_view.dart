import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/food_item.dart';
import '../../../routes/app_pages.dart';
import '../widget/categories_widget.dart';
import '../widget/foodgrid_widget.dart';
import '../widget/header_widget.dart';
import '../widget/search_widget.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[600],
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: BorderRadius.circular(17.sp),
        ),
        child: Column(
          children: [
            Container(
              height: 320.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.r),
                  bottomRight: Radius.circular(20.r),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 40.sp),
                  Padding(padding: const EdgeInsets.all(8.0), child: Header()),
                  SizedBox(height: 10.sp),
                  CustomSearchBar(onChanged: controller.updateSearchText),

                  SizedBox(height: 10.sp),
                  buildCategories(controller),
                ],
              ),
            ),
            buildFoodGrid(controller),
          ],
        ),

      ),
    );
  }
}
