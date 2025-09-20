import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/message.dart';
import '../controllers/chat_screen_cotrollers.dart';

class CustomerSupportView extends GetView<CustomerSupportController> {
  const CustomerSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),

        // title: Text(
        //   'Customer support',
        //   style: GoogleFonts.roboto(
        //     color: Colors.black,
        //     fontSize: 18.sp,
        //     fontWeight: FontWeight.w500,
        //   ),
        // ),
        actions: [
          IconButton(
            icon: const ImageIcon(
              AssetImage("assets/images/chat_bar.png"),
              color: Color(0xFF3C2F2F),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(

        children: [
          // Messages list
          Expanded(
            child: Obx(() {
              // Ensure we scroll after every rebuild
              WidgetsBinding.instance.addPostFrameCallback((_) {
                controller.scrollToBottom();
              });

              return ListView.builder(
                controller: controller.scrollController,
                // NEW: attach controller
                padding: EdgeInsets.all(16.w),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final MessageModel message = controller.messages[index];
                  final bool isUser = message.isUser;

                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: isUser
                          // ---------- USER MESSAGE: right side ----------
                          ? [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 10.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFF4444),
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.05,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Text(
                                        message.text,
                                        style: GoogleFonts.roboto(
                                          color: Colors.white,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Obx(
                                      () => Text(
                                        message.timeAgo.value,
                                        style: GoogleFonts.roboto(
                                          color: Colors.grey[500],
                                          fontSize: 11.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8.w),
                              CircleAvatar(
                                radius: 20.r,
                                backgroundImage: message.userAvatar != null
                                    ? AssetImage(message.userAvatar!)
                                    : null,
                                backgroundColor: Colors.grey[300],
                                child: message.userAvatar == null
                                    ? Icon(
                                        Icons.person,
                                        color: Colors.white,
                                        size: 22.sp,
                                      )
                                    : null,
                              ),
                            ]
                          // ---------- SUPPORT MESSAGE: left side ----------
                          : [
                              CircleAvatar(
                                radius: 20.r,
                                backgroundImage: const NetworkImage(
                                  'https://via.placeholder.com/40',
                                ),
                                backgroundColor: Colors.grey[800],
                                child: const Icon(
                                  Icons.support_agent,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 10.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.05,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Text(
                                        message.text,
                                        style: GoogleFonts.roboto(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Obx(
                                      () => Text(
                                        message.timeAgo.value,
                                        style: GoogleFonts.roboto(
                                          color: Colors.grey[500],
                                          fontSize: 11.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                    ),
                  );
                },
              );
            }),
          ),

          // Typing indicator (reactive)
          Obx(
            () => controller.isTyping.value
                ? Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20.r,
                          backgroundColor: Colors.grey[800],
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(3, (i) {
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 4.w),
                                child: TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 600),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  builder: (context, value, child) {
                                    return Transform.translate(
                                      offset: Offset(0, -2 * value),
                                      child: Container(
                                        width: 6.w,
                                        height: 6.w,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[400],
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          // Message input (inline)
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                      child: TextField(
                        controller: controller.messageController,
                        style: GoogleFonts.roboto(fontSize: 14.sp),
                        decoration: InputDecoration(
                          hintText: 'Type here...',
                          hintStyle: GoogleFonts.roboto(
                            color: Colors.grey[400],
                            fontSize: 14.sp,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                        ),
                        onSubmitted: (_) => controller.sendMessage(),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: controller.sendMessage,
                    child: Container(
                      width: 50.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF2A39),
                        borderRadius: BorderRadius.all(Radius.circular(30.r)),
                      ),
                      child: ImageIcon(
                        const AssetImage('assets/images/arrow.png'),
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
