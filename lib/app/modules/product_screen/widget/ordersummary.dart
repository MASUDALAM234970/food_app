import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/product_screen/widget/showSuccessDialog.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  _OrderSummaryState createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  bool isMasterCardSelected = false;
  bool isVisaCardSelected = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 5, top: 10),
          child: Text(
            'Order summary',
            style: GoogleFonts.poppins(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Text(
                'Order  ',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 10),
              child: Text(
                '\$16.48',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Text(
                'Taxes',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 10),
              child: Text(
                '\$0.3',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Text(
                'Delivery fees',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 10),
              child: Text(
                '\$1.5',
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7D7D7D),
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Text(
                'Total',
                style: GoogleFonts.roboto(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff3C2F2F),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 10),
              child: Text(
                '\$18.19',
                style: GoogleFonts.roboto(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff3C2F2F),
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 12),
              child: Text(
                'Estimated delivery time: ',
                style: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff3C2F2F),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 15, top: 12),
              child: Text(
                ' 15 - 30mins',
                style: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff3C2F2F),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, top: 50),
          child: Text(
            'Payment methods',
            style: GoogleFonts.poppins(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xff3C2F2F),
            ),
          ),
        ),
        // MasterCard selection
        GestureDetector(
          onTap: () {
            setState(() {
              isMasterCardSelected = !isMasterCardSelected;
              isVisaCardSelected =
                  false; // Deselect Visa card if MasterCard is selected
            });
          },
          child: Container(
            height: 80.h,
            width: 392,
            padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
            decoration: BoxDecoration(
              color: isMasterCardSelected ? Color(0xff3C2F2F) : Colors.white,
              borderRadius: BorderRadius.circular(11.sp),
              boxShadow: [
                BoxShadow(
                  color: Color(0xff3C2F2F).withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: Image.asset(
                        'assets/icons/mastercard.png',
                        height: 42.sp,
                        width: 70.sp,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Padding(
                      padding: const EdgeInsets.only(left: 18, top: 12),
                      child: Column(
                        children: [
                          Text(
                            'Credit card',
                            style: GoogleFonts.roboto(
                              fontSize: 14.sp,
                              color: isMasterCardSelected
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '5105 **** **** 0505',
                            style: GoogleFonts.roboto(
                              fontSize: 12.sp,
                              color: isMasterCardSelected
                                  ? Colors.grey[300]
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10, top: 5),
                  child: ImageIcon(
                    AssetImage('assets/icons/circle.png'),
                    size: 20.sp,
                    color: isVisaCardSelected
                        ? Colors.white
                        : Color(0xffFFFFFF),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 15.h),
        // VisaCard selection
        GestureDetector(
          onTap: () {
            setState(() {
              isVisaCardSelected = !isVisaCardSelected;
              isMasterCardSelected =
                  false; // Deselect MasterCard if Visa card is selected
            });
          },
          child: Container(
            height: 80.h,
            width: 392,
            padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
            decoration: BoxDecoration(
              color: isVisaCardSelected ? Color(0xff3C2F2F) : Colors.white,
              borderRadius: BorderRadius.circular(11.sp),
              boxShadow: [
                BoxShadow(
                  color: Color(0xff3C2F2F).withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: Image.asset(
                        'assets/icons/visa.png',
                        height: 33.sp,
                        width: 83.sp,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Padding(
                      padding: const EdgeInsets.only(left: 18, top: 12),
                      child: Column(
                        children: [
                          Text(
                            'Credit card',
                            style: GoogleFonts.roboto(
                              fontSize: 14.sp,
                              color: isVisaCardSelected
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '3566 **** **** 0505',
                            style: GoogleFonts.roboto(
                              fontSize: 12.sp,
                              color: isVisaCardSelected
                                  ? Colors.grey[300]
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10, top: 5),
                  child: ImageIcon(
                    AssetImage('assets/icons/circle.png'),
                    size: 20.sp,
                    color: isVisaCardSelected
                        ? Colors.white
                        : Color(0xffFFFFFF),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        Row(
          children: [
            Checkbox(
              value: true,
              onChanged: (value) {},
              activeColor: Colors.red,
            ),
            Text(
              'Save card details for future payments',
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                color: Color(0xff808080),
              ),
            ),
          ],
        ),

        SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // Ensures text alignment on the left
                children: [
                  Text(
                    'Total price',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff808080),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: '\$',
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w700,

                            color: Color(0xffEF2A39), // Dollar symbol in black
                          ),
                        ),
                        TextSpan(
                          text: '18.19',
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff000000),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                height: 70.h,
                width: 200.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    // Handle order now action
                    showSuccessDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3C2F2F),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 20.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Pay Now',
                    style: GoogleFonts.roboto(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
