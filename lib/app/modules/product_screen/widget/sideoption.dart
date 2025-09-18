import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/product_screen_cotrollers.dart';
class sideoption extends StatelessWidget {
  const sideoption({
    super.key,
    required this.controller,
  });

  final ProductScreenController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
    );
  }
}