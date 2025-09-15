import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget CustomSearchBar({required ValueChanged<String> onChanged}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10.sp),
    child: Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: GoogleFonts.roboto(
                    color: const Color(0xFF3C2F2F),
                    fontWeight: FontWeight.w500// AA=FF, RGB=3C2F2F
                ),

                prefixIcon: ImageIcon(
                  const AssetImage('assets/navigationbar/search.png'),
                  size: 30,
                  color: Colors.black,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 50.w,
          height: 50.h,
          decoration: BoxDecoration(
            color: const Color(0xFFEF2A39),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: ImageIcon(
            const AssetImage('assets/navigationbar/setting.png'),
            size: 30.sp,
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}