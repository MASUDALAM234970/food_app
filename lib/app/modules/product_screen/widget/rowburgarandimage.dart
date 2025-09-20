import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/product_screen/widget/portion.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/product_screen_cotrollers.dart';

class rowburgarandimage extends StatelessWidget {
  const rowburgarandimage({super.key, required this.controller});

  final ProductScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          'assets/images/pngwing 12.png',
          height: 230.h,
          width: 150.w,
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 10, top: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 0),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Customize',
                          style: GoogleFonts.roboto(
                            fontSize: 17.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold, // Bold for "Customize"
                          ),
                        ),
                        TextSpan(
                          text: ' Your Burger',
                          style: GoogleFonts.roboto(
                            fontSize: 12.sp,
                            color: Colors.black,
                            fontWeight: FontWeight
                                .w500, // Regular weight for the rest of the text
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 0),
                  child: FadeIn(
                    duration: const Duration(milliseconds: 80),
                    delay: Duration(microseconds: 1200),
                    child: Text(
                      'to Your Tastes. Ultimate ',
                      style: GoogleFonts.roboto(
                        fontSize: 12.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 0),
                  child: Text(
                    'Experience',
                    style: GoogleFonts.roboto(
                      fontSize: 12.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                // Increased spacing to match image
                // Spicy Slider
                Padding(
                  padding: const EdgeInsets.only(left: 15, top: 4),
                  child: Text(
                    'Spicy',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 0, top: 5),
                      child: SizedBox(
                        width: 150.w,
                        // Fixed width for slider to match image
                        child: Obx(
                          () => SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 6.h,
                              activeTrackColor: const Color(0xFFE53E3E),
                              inactiveTrackColor: const Color(0xFFF0F0F0),
                              thumbColor: Colors.white,
                              overlayColor: const Color(0x22E53E3E),
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 10.r,
                                pressedElevation: 2,
                              ),
                              overlayShape: RoundSliderOverlayShape(
                                overlayRadius: 18.r,
                              ),
                            ),
                            child: Slider(
                              value: controller.spicyLevel.value,
                              onChanged: controller.updateSpicyLevel,
                              min: 0,
                              max: 1,
                              divisions: 5,
                              // Increased divisions for smoother control
                              label: controller.spicyLabel,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),

                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, right: 2),
                      child: Text(
                        'Mild',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Padding(
                      padding: const EdgeInsets.only(left: 80, right: 2),
                      child: Text(
                        'Hot',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFFE53E3E),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                // Spacing before portion section
                // Portion Section
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 10),
                  child: Text(
                    'Portion',
                    style: GoogleFonts.roboto(
                      fontSize: 16.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Portion(controller: controller),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
