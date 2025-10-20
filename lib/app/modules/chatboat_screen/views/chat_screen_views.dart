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
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Customer support',
          style: GoogleFonts.roboto(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_horiz, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final message = controller.messages[index];
                return _buildMessageBubble(message);
              },
            )),
          ),
          Obx(() => controller.isTyping.value
              ? _buildTypingIndicator()
              : SizedBox.shrink()),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(MessageModel message) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: message.isUser
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
        children: [
          // Show receiver's avatar (left side for support)
          if (!message.isUser)
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: CircleAvatar(
                radius: 20.r,
                backgroundImage: NetworkImage('https://via.placeholder.com/40'), // Support avatar
                backgroundColor: Colors.grey[800],
                child: const Icon(Icons.support_agent, color: Colors.white, size: 20),
              ),
            ),

          // Message bubble with flexible width
          Flexible(
            child: Column(
              crossAxisAlignment: message.isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: message.isUser
                        ? Color(0xFFFF4444) // User's message bubble color
                        : Colors.white,   // Support's message bubble color
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    message.text,
                    style: GoogleFonts.roboto(
                      color: message.isUser ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                // Show the time the message was sent
                Obx(() => Text(
                  message.timeAgo.value,
                  style: GoogleFonts.roboto(
                    color: Colors.grey[500],
                    fontSize: 11.sp,
                  ),
                )),
              ],
            ),
          ),

          // Show sender's avatar (right side for user)
          if (message.isUser)
            Padding(
              padding: EdgeInsets.only(left: 8.w),
              child: CircleAvatar(
                radius: 20.r,
                backgroundImage: message.userAvatar != null
                    ? NetworkImage(message.userAvatar!)
                    : NetworkImage('https://via.placeholder.com/40'), // Default user avatar
                backgroundColor: Colors.grey[300],
                child: message.userAvatar == null
                    ? const Icon(Icons.person, color: Colors.white, size: 20)
                    : null,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: Colors.grey[800],
            child: Icon(Icons.person, color: Colors.white, size: 20.sp),
          ),
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTypingDot(0),
                SizedBox(width: 4.w),
                _buildTypingDot(1),
                SizedBox(width: 4.w),
                _buildTypingDot(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDot(int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600),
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
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -2),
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
                  color: Color(0xFFEF2A39),
                  borderRadius: BorderRadius.all(Radius.circular(30.r)),
                ),
                child: ImageIcon(
                  AssetImage('assets/icons/circle.png'),
                  color: Colors.white,
                  size: 10.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
