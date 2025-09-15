
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget Header() {
  return Container(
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
                fontWeight: FontWeight.w400,
                color: const Color(0xFF3C2F2F),
              ),
            ),
            Text(
              'Order your favourite food!',
              style: GoogleFonts.poppins(fontSize: 18.sp, fontWeight: FontWeight.w500, color: Color(0xFF6A6A6A)),
            ),
          ],
        ),
        Container(
          width: 60.sp,
          height: 60.sp,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(12.r),
            image: DecorationImage(image: AssetImage('assets/images/ic_header_image.png'), fit: BoxFit.cover),
          ),

        ),
      ],
    ),
  );
}