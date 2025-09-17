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
    List<Widget> navItems(int current) => [
      ImageIcon(
        const AssetImage('assets/navigationbar/home.png'),
        size: 24,
        color: current == 0 ? Colors.white : Colors.white,
      ),
      ImageIcon(
        const AssetImage('assets/navigationbar/person.png'),
        size: 24,
        color: current == 0 ? Colors.white : Colors.white,
      ),
      GestureDetector(
        onTap: () {
          Get.toNamed(
            Routes.PRODUCTDETAILS_SCREEEN,

          );
        },
        child: ImageIcon(
          const AssetImage('assets/navigationbar/add.png'),
          size: 72,
          color: current == 2 ? Colors.white : Colors.white,
        ),
      ),
      ImageIcon(
        const AssetImage('assets/navigationbar/message.png'),
        size: 24,
        color: current == 2 ? Colors.white : Colors.white,
      ),
      ImageIcon(
        const AssetImage('assets/navigationbar/heart.png'),
        size: 24,
        color: current == 2 ? Colors.white : Colors.white,
      ),
    ];
    //   final HomeScreenController controller = Get.put(HomeScreenController());
    return Scaffold(
      backgroundColor: Colors.grey[600],
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17.sp),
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

      bottomNavigationBar: Obx(
        () => CurvedNavigationBar(
          color: const Color(0xFFEF2A39),
          height: 70,
          index: controller.index.value,
          items: navItems(controller.index.value),
          onTap: controller.onTabChanged,
        ),
      ),
    );
  }
}
