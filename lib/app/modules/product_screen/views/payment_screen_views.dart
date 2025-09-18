import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/app/modules/product_screen/controllers/product_screen_cotrollers.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widget/oderpayment.dart';
import '../widget/ordersummary.dart';

class PaymentScreenViews extends GetView<ProductScreenController> {
  const PaymentScreenViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
      body: Column(
        children: [
          // Order Summary Card
          Expanded(
            child: Container(
              margin: EdgeInsets.all(2.w),
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.sp),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: OrderSummary(),
            ),
          ),
        ],
      ),
    );
  }
}
