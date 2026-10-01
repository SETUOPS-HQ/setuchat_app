import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/chat_message_model.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;
  final String customerAvatar;

  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.customerAvatar,
  });

  @override
  Widget build(BuildContext context) {
    if (message.isDateDivider) {
      return _buildDateDivider(message.dateLabel ?? '');
    }

    switch (message.senderType) {
      case MessageSenderType.customer:
        return _buildCustomerMessage();
      case MessageSenderType.agent:
        return _buildAgentMessage();
      case MessageSenderType.aiCopilot:
        return _buildAiCopilotMessage();
    }
  }

  Widget _buildDateDivider(String date) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: const Color(0xFF0C1F32),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: const Color(0xFF163756),
              width: 0.8,
            ),
          ),
          child: Text(
            date,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF88A0B8),
              letterSpacing: 0.6,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerMessage() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Customer Avatar
          ClipOval(
            child: Image.asset(
              customerAvatar.isNotEmpty ? customerAvatar : Assets.images.user.path,
              width: 28.r,
              height: 28.r,
              fit: BoxFit.cover,
            ),
          ),
          UIHelper.horizontalSpace(8.w),

          // Message Bubble
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: const Color(0xFF0C1F32),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14.r),
                  topRight: Radius.circular(14.r),
                  bottomRight: Radius.circular(14.r),
                  bottomLeft: Radius.circular(4.r),
                ),
                border: Border.all(
                  color: const Color(0xFF143350),
                  width: 0.8,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      height: 1.35,
                    ),
                  ),
                  UIHelper.verticalSpace(3.h),
                  Text(
                    message.time,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      color: const Color(0xFF88A0B8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 48.w),
        ],
      ),
    );
  }

  Widget _buildAgentMessage() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header label: 👤 Agent Response
          Padding(
            padding: EdgeInsets.only(right: 36.w, bottom: 4.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  color: const Color(0xFF2FE5A7),
                  size: 13.sp,
                ),
                UIHelper.horizontalSpace(4.w),
                Text(
                  'Agent Response',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF2FE5A7),
                  ),
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(width: 48.w),
              Flexible(
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0075FF),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.r),
                      topRight: Radius.circular(14.r),
                      bottomLeft: Radius.circular(14.r),
                      bottomRight: Radius.circular(4.r),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        message.text,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1.35,
                        ),
                      ),
                      UIHelper.verticalSpace(4.h),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            message.time,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5.sp,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Icon(
                            Icons.done_all_rounded,
                            size: 14.sp,
                            color: const Color(0xFF00E5FF),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              // Agent circle icon
              Container(
                width: 28.r,
                height: 28.r,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFF0B243B),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: Colors.white.withValues(alpha: 0.85),
                  size: 16.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAiCopilotMessage() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header label: 🤖 AI Copilot • Escalation
          Padding(
            padding: EdgeInsets.only(right: 36.w, bottom: 4.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: const Color(0xFF082D42),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: const Color(0xFF0E5076),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.smart_toy_outlined,
                    color: const Color(0xFF00E5FF),
                    size: 12.sp,
                  ),
                  UIHelper.horizontalSpace(4.w),
                  Text(
                    'AI Copilot • ${message.escalationTag ?? "Assistant"}',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF00E5FF),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(width: 48.w),
              Flexible(
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B243B),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.r),
                      topRight: Radius.circular(14.r),
                      bottomLeft: Radius.circular(14.r),
                      bottomRight: Radius.circular(4.r),
                    ),
                    border: Border.all(
                      color: const Color(0xFF14456F),
                      width: 0.8,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        message.text,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1.35,
                        ),
                      ),
                      UIHelper.verticalSpace(4.h),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            message.time,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5.sp,
                              color: const Color(0xFF88A0B8),
                            ),
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Icon(
                            Icons.done_all_rounded,
                            size: 14.sp,
                            color: const Color(0xFF00E5FF),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              // AI Robot avatar
              Container(
                width: 28.r,
                height: 28.r,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFF00A3FF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.smart_toy_rounded,
                  color: Colors.white,
                  size: 16.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
