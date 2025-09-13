import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[600],
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.all(1.sp),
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
      // bottomNavigationBar: _buildBottomNavBar(),
    );
  }
}

Widget _Header() {
  return Container(
    padding: EdgeInsets.all(20),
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

// Widget _buildCategories() {
//   return Container(
//     height: 60,
//     margin: EdgeInsets.symmetric(vertical: 10),
//     child: Obx(() => ListView.builder(
//       scrollDirection: Axis.horizontal,
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       itemCount: controller.categories.length,
//       itemBuilder: (context, index) {
//         bool isSelected = controller.selectedCategoryIndex.value == index;
//         return GestureDetector(
//           onTap: () => controller.selectCategory(index),
//           child: Container(
//             margin: EdgeInsets.only(right: 15),
//             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//             decoration: BoxDecoration(
//               color: isSelected ? Color(0xFFE53E3E) : Colors.grey[200],
//               borderRadius: BorderRadius.circular(20),
//             ),
//             // child: Text(
//             //   controller.categories[index],
//             //   style: TextStyle(
//             //     color: isSelected ? Colors.white : Colors.grey[700],
//             //     fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             //   ),
//             // ),
//           ),
//         );
//       },
//     )),
//   );
// }
