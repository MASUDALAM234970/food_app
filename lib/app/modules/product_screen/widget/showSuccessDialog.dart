import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void showSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevents dismissing by tapping outside
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Color(0xFfFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.sp),
        ),
        elevation: 5,
        child: Container(
          height: 400.h,
          width: 340.w,

          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 20,),
              Container(
                width: 90.w,
                height: 90.h,
                padding: EdgeInsets.all(2.h),
                decoration: BoxDecoration(
                  color: Color(0xffEF2A39),
                  shape: BoxShape.circle,
                ),
                child: ImageIcon(
                  AssetImage('assets/icons/check.png'),
                  size: 40.sp,
                  color: Color(0xffFFFFFF),
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Success !',
                style: GoogleFonts.poppins(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffEF2A39),
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                'Your payment was successful.\nA receipt for this purchase has been sent to your email.',
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                  color: Color(0xff808080),
                ),
              ),
              SizedBox(height: 90.h),
              Container(
                width: 220.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: Color(0xffEF2A39), // Apply the color directly to the container
                  borderRadius: BorderRadius.circular(15.sp),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Closes the dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent, // Transparent background so the container color is visible
                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(20.sp),
                    ),
                    padding: EdgeInsets.zero, // Remove padding, since the container already provides padding
                  ),
                  child: Center( // Center the text inside the button
                    child: Text(
                      'Go Back',
                      style: GoogleFonts.roboto(
                        fontSize: 16.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              )

            ],
          ),
        ),
      );
    },
  );
}
