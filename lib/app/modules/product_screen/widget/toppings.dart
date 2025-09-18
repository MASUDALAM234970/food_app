import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/product_screen_cotrollers.dart';
class Toppin extends StatelessWidget {
  const Toppin({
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
    );
  }
}