import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/customer_model.dart';

class ConversationThreadCard extends StatefulWidget {
  final CustomerConversationThread thread;
  final VoidCallback onOpenInInbox;

  const ConversationThreadCard({
    super.key,
    required this.thread,
    required this.onOpenInInbox,
  });

  @override
  State<ConversationThreadCard> createState() => _ConversationThreadCardState();
}

class _ConversationThreadCardState extends State<ConversationThreadCard> {
  bool _isQuickPreviewExpanded = false;

  Color _getChannelColor(CustomerChannel channel) {
    switch (channel) {
      case CustomerChannel.facebook:
        return const Color(0xFF1877F2);
      case CustomerChannel.webChat:
      case CustomerChannel.webWidget:
        return const Color(0xFF00B4FF);
      case CustomerChannel.whatsApp:
        return const Color(0xFF25D366);
      case CustomerChannel.instagram:
        return const Color(0xFFE4405F);
    }
  }

  IconData _getChannelIcon(CustomerChannel channel) {
    switch (channel) {
      case CustomerChannel.facebook:
        return Icons.share_rounded;
      case CustomerChannel.webChat:
      case CustomerChannel.webWidget:
        return Icons.language_rounded;
      case CustomerChannel.whatsApp:
        return Icons.chat_rounded;
      case CustomerChannel.instagram:
        return Icons.camera_alt_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final thread = widget.thread;
    final channelColor = _getChannelColor(thread.channel);
    final channelIcon = _getChannelIcon(thread.channel);

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1522),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: const Color(0xFF172B40), width: 1.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top row: Channel icon, channel + thread ID, time, AI Autopilot, Resolved
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Circular channel icon container
              Container(
                width: 32.r,
                height: 32.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: channelColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: channelColor.withValues(alpha: 0.40),
                    width: 1.r,
                  ),
                ),
                child: Icon(channelIcon, color: channelColor, size: 15.sp),
              ),

              UIHelper.horizontalSpace(10.w),

              // Title and timestamp
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6.w,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          thread.channel.label,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          thread.id,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(2.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          color: Colors.white.withValues(alpha: 0.40),
                          size: 11.5.sp,
                        ),
                        UIHelper.horizontalSpace(4.w),
                        Text(
                          thread.timeAgo,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.sp,
                            color: Colors.white.withValues(alpha: 0.50),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              UIHelper.horizontalSpace(6.w),

              // Status badges
              Flexible(
                child: Wrap(
                  spacing: 6.w,
                  runSpacing: 4.h,
                  alignment: WrapAlignment.end,
                  children: [
                    if (thread.isAiAutopilot)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.5.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF07272C),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: const Color(
                              0xFF00C49F,
                            ).withValues(alpha: 0.45),
                            width: 0.8.r,
                          ),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.smart_toy_outlined,
                                color: const Color(0xFF00E5A3),
                                size: 11.5.sp,
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Text(
                                'AI Autopilot',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.5.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00E5A3),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.5.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF131D28),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: const Color(0xFF22374E),
                          width: 0.8.r,
                        ),
                      ),
                      child: Text(
                        thread.status,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          // 2. Middle Message Preview Box
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: const Color(0xFF060E17),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xFF122436), width: 0.8.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: Colors.white.withValues(alpha: 0.45),
                      size: 12.sp,
                    ),
                    UIHelper.horizontalSpace(6.w),
                    Text(
                      'Last Message:',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.50),
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(5.h),
                Text(
                  '"${thread.lastMessage}"',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    fontStyle: FontStyle.italic,
                    color: Colors.white.withValues(alpha: 0.90),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          // 3. Quick Preview accordion expander
          if (thread.previewMessages.isNotEmpty) ...[
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFF081421),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF162D44),
                      width: 0.8.r,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recent Transcript Preview',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00B4FF),
                        ),
                      ),
                      UIHelper.verticalSpace(8.h),
                      ...thread.previewMessages.map((msg) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 7.h,
                            ),
                            decoration: BoxDecoration(
                              color: msg.isCustomer
                                  ? const Color(0xFF0D2338)
                                  : const Color(0xFF061826),
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: msg.isCustomer
                                    ? const Color(0xFF173F64)
                                    : const Color(0xFF0A2B42),
                                width: 0.6.r,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        msg.sender,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5.sp,
                                          fontWeight: FontWeight.w600,
                                          color: msg.isCustomer
                                              ? Colors.white
                                              : const Color(0xFF00E5A3),
                                        ),
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(8.w),
                                    Text(
                                      msg.time,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9.5.sp,
                                        color: Colors.white.withValues(
                                          alpha: 0.40,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(3.h),
                                Text(
                                  msg.text,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5.sp,
                                    color: Colors.white.withValues(alpha: 0.85),
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              crossFadeState: _isQuickPreviewExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 220),
            ),
          ],

          UIHelper.verticalSpace(10.h),

          // 4. Bottom row: Quick Preview on left, Inbox on right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Quick Preview Toggle
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _isQuickPreviewExpanded = !_isQuickPreviewExpanded;
                    });
                  },
                  borderRadius: BorderRadius.circular(8.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 6.h,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isQuickPreviewExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: Colors.white.withValues(alpha: 0.70),
                          size: 16.sp,
                        ),
                        UIHelper.horizontalSpace(4.w),
                        Text(
                          'Quick Preview',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Inbox Button
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onOpenInInbox,
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.5.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0091FF),
                      borderRadius: BorderRadius.circular(8.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFF0091FF,
                          ).withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Inbox',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Icon(
                          Icons.open_in_new_rounded,
                          color: Colors.white,
                          size: 13.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
