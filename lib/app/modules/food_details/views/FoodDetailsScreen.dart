import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/food_item.dart';
import '../controllers/food_details_controllers.dart';
import '../widget/buildPriceOrderSection.dart';

class FoodDetailsScreen extends GetView<FoodDetailController> {
  const FoodDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final item = controller.item.value;
      if (item == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      return Scaffold(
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
        body: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Food Image
              Expanded(
                flex: 2,
                child: Center(
                  child: Image.asset(
                    item.image,
                    width: 350.w,
                    height: 355.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Details Section
              Expanded(
                flex: 3,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const ImageIcon(
                                AssetImage('assets/navigationbar/star.png'),
                                size: 16,
                                color: Color(0xFFFF9633),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                item.rating.toString(),
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '• ${item.deliveryTime} mins',
                                style: GoogleFonts.roboto(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.name,
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.normal,
                          color: const Color(0xFF3C2F2F),
                          fontSize: 20.sp,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.description,
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.normal,
                          color: const Color(0xFF3C2F2F),
                          fontSize: 14.sp,
                        ),
                      ),

                      SizedBox(height: 16.h),

                      Row(
                       // mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 0, top: 10),
                            child: Text(
                              'Spicy',
                              style: GoogleFonts.roboto(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Padding(
                            padding: EdgeInsets.only(left: 150, top: 10),
                            child: Text(
                              'Portion',
                              style: GoogleFonts.roboto(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: 12.h),
                      // Spicy Slider and Portion Selector

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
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
                                  divisions: 3,
                                  label: controller.spicyLabel,
                                ),
                              ),
                            ),
                          ),

                          _buildPortionButton(icon: Icons.remove, onPressed: controller.decreasePortion),
                          SizedBox(width: 12.w),
                          Obx(
                                () => Container(
                              width: 40.w,
                              height: 40.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                '${controller.portion.value}',
                                style: GoogleFonts.roboto(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          _buildPortionButton(icon: Icons.add, onPressed: controller.increasePortion),

                        ],
                      ),

                      const Spacer(),

                      // Price and Order Button Section
                      buildPriceOrderSection(item),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }); // ✅ closes Obx
  }

  Widget _buildPortionButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: const Color(0xFFE53E3E),
      borderRadius: BorderRadius.circular(10.r),
      elevation: 0,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1AE53E3E),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: Colors.white, size: 18.sp),
        ),
      ),
    );
  }

  // 4) Price chip + big ORDER button — rounded pills, weights like screenshot

}
