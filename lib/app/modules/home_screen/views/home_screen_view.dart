import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  @override
  Widget build(BuildContext context) {

    List<Widget> navItems(int current) => [
      Icon(Icons.home,     size: 30, color: current == 0 ? Colors.white : Colors.white70),
      Icon(Icons.search,   size: 30, color: current == 1 ? Colors.white : Colors.white70),
      Icon(Icons.add, size: 30, color: current == 2 ? Colors.white : Colors.white70),
      Icon(Icons.settings, size: 30, color: current == 3 ? Colors.white : Colors.white70),
      Icon(Icons.favorite,   size: 30, color: current == 4 ? Colors.white : Colors.white70),
    ];



    return Scaffold(
      backgroundColor: Colors.grey[600],
      body: SafeArea(
        child: SizedBox(
          width: 700.w,
          height: 1400.h,
          child: Container(
          //  margin: EdgeInsets.all(1.sp),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17.sp),
            ),
            child: Column(
              children: [
                _Header(),
                _SearchBar(),
                // _buildCategories(),
                //    _buildFoodGrid(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Obx(() => CurvedNavigationBar(
        color: const Color(0xFFEF2A39),
   //     backgroundColor: Colors.blue, // color behind the bar
        height: 70,
        index: controller.index.value,
        items: navItems(controller.index.value),
        onTap: controller.onTabChanged,
      )),
    );
  }
}

Widget _Header() {
  return Container(
  //  padding: EdgeInsets.all(20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Foodgo',
              style: GoogleFonts.lobster(
                fontSize: 45.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3C2F2F),
              ),
            ),

            Text(
              'Order your favourite food!',
              style: TextStyle(
                fontSize: 18.sp,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        SizedBox(
          width: 75.sp,
          height: 75.sp,
          child: CircleAvatar(

            radius: 25.sp,
            backgroundImage: AssetImage('assets/images/ic_header_image.png'),
          ),
        ),

      ],
    ),
  );
}
Widget _SearchBar() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10.sp),
    child: Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: TextField(
            //  onChanged: controller.updateSearchText,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        // Side filter button
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFFEF2A39),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.tune,
            color: Colors.white,
            size: 24,
          ),
        ),
      ],
    ),
  );
}


