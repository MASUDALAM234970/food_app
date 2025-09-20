import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/profile_screen/controllers/profile_screen_controlle.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreenViews extends GetView<ProfileScreenController> {
  const ProfileScreenViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEF2A39),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                // Header with gradient and profile image
                Container(
                  height: 250.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFEF2A39), // Start color
                        Color(0xFFFF2A9D), // Middle color
                        Color(0xFFEF2A39), // End color
                      ],
                      stops: [
                        0.0, // Start color at the beginning of the gradient
                        0.5, // Middle color at the halfway point
                        1.0, // End color at the end of the gradient
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),

                  child: Stack(
                    children: [
                      // Left image (positioned on the left side)
                      Positioned(
                        left: 0, // Adjust the position as needed
                        top: 80, // Adjust the vertical position as needed
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.2),
                            BlendMode.dstATop,
                          ),
                          child: Image.asset(
                            'assets/images/left.png',
                            // Set height if needed
                          ),
                        ),
                      ),
                      // Right image (positioned on the right side)
                      Positioned(
                        right: 0, // Adjust the position as needed
                        top: 90,
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.2),
                            BlendMode.dstATop,
                          ),
                          child: Image.asset(
                            'assets/images/right.png',
                            // width: 70.w,  // Set width if needed
                            // height: 70.h, // Set height if needed
                          ),
                        ),
                      ),
                      // Row with icons (positioned at the top of the screen)
                      Positioned(
                        top: 60.w,
                        // Adjust the vertical position as needed
                        left: 16.w,
                        // Adjust left padding for the back icon
                        right: 16.w,
                        // Adjust right padding for the settings icon
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 28.sp,
                            ),
                            Icon(
                              Icons.settings,
                              color: Colors.white,
                              size: 28.sp,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Main content
                Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height - 290.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(34.r),
                      topRight: Radius.circular(34.r),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 20.h),

                        // Name field
                        Container(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                initialValue: 'Sophia Patel',
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF3C2F2F),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Name",
                                  labelStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),

                                  hintText: 'Enter your name',
                                  hintStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(35.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey[200]!,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFFffffff),
                                      width: 4,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFF808080),
                                      width: 0.5.w,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 14.h,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25.h),

                        // Email field (highlighted)
                        Container(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                initialValue: 'sophiapatel@gmail.com',
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF3C2F2F),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Email",
                                  labelStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),

                                  hintText: 'Enter your email address',
                                  hintStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(35.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey[200]!,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFFffffff),
                                      width: 4,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFF808080),
                                      width: 0.5.w,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 14.h,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 25.h),
                        // Delivery address field
                        Container(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                initialValue:
                                    '123 Main St Apartment 4A,New York, NY ',
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF3C2F2F),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Delivery address",
                                  labelStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),

                                  hintText: 'Enter your address',
                                  hintStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(35.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey[200]!,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFFffffff),
                                      width: 4,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFF808080),
                                      width: 0.5.w,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 14.h,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 25.h),
                        // Password field
                        Container(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                initialValue: '********',
                                keyboardType: TextInputType.emailAddress,
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF3C2F2F),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: "password ",
                                  labelStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),

                                  hintText: 'Enter your password',
                                  hintStyle: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    color: Color(0xFF808080),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(35.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey[200]!,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFFffffff),
                                      width: 4,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: Color(0xFF808080),
                                      width: 0.5.w,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 14.h,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),

                        Padding(
                          padding: const EdgeInsets.only(left: 12.0, right: 12),
                          child: Divider(color: Color(0xffE8E8E8), height: 3.h),
                        ),

                        SizedBox(height: 32.h),
                        // Menu items
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Payment Details',
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF808080),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: Colors.grey[400],
                                size: 26.sp,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Order history',
                                style: GoogleFonts.roboto(
                                  fontSize: 18.sp,
                                  color: Color(0xFF808080),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: Colors.grey[400],
                                size: 26.sp,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        // Action buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF3C2F2F),
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 18.sp,
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      'Edit Profile',
                                      style: GoogleFonts.roboto(
                                        color: Colors.white,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: Color(0xFFFF4500),
                                    width: 1.5,
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Log out',
                                      style: GoogleFonts.roboto(
                                        color: Color(0xFFEF2A39),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Icon(
                                      Icons.logout,
                                      color: Color(0xFFFF4500),
                                      size: 18.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Positioned(
              top: 140.sp,
              right: 110.sp,

              child: Container(
                width: 139.sp,
                height: 139.sp,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFEF2A39), width: 4.w),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(25.r),
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/ic_header_image.png',
                    ),
                    fit: BoxFit.cover

                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
