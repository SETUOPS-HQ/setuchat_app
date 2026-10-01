import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/inbox_conversation_model.dart';

class InboxConversationCard extends StatelessWidget {
  final InboxConversationModel conversation;
  final VoidCallback? onTap;

  const InboxConversationCard({
    super.key,
    required this.conversation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: const Color(0xFF071421),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: const Color(0xFF10283E),
            width: 1.r,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Avatar with channel icon badge overlay
            _buildAvatarWithChannelBadge(),

            UIHelper.horizontalSpace(12.w),

            // 2. Middle Content & Right Side Badges
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Time Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          conversation.customerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      Text(
                        conversation.time,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF88A0B8),
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(3.h),

                  // Last message and Unread badge Row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.5.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ),
                      if (conversation.unreadCount > 0) ...[
                        UIHelper.horizontalSpace(8.w),
                        _buildUnreadBadge(),
                      ],
                    ],
                  ),

                  UIHelper.verticalSpace(8.h),

                  // Tags (Status Pill + Category Pill)
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _buildStatusPill(conversation.statusTag),
                      _buildCategoryPill(conversation.categoryTag),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarWithChannelBadge() {
    return SizedBox(
      width: 48.r,
      height: 48.r,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Circular Avatar
          ClipOval(
            child: Image.asset(
              conversation.avatarPath,
              width: 48.r,
              height: 48.r,
              fit: BoxFit.cover,
            ),
          ),

          // Channel icon badge at bottom-right
          Positioned(
            right: -2.w,
            bottom: -2.h,
            child: Container(
              width: 17.r,
              height: 17.r,
              decoration: const BoxDecoration(
                color: Color(0xFF071421),
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(1.5.r),
              child: _buildChannelIcon(conversation.channel),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChannelIcon(ChannelType channel) {
    switch (channel) {
      case ChannelType.whatsapp:
        return SvgPicture.asset(Assets.icons.whatsapp);
      case ChannelType.facebook:
        return SvgPicture.asset(Assets.icons.messenger);
      case ChannelType.instagram:
        return SvgPicture.asset(Assets.icons.instagram);
      case ChannelType.webchat:
        return SvgPicture.asset(Assets.icons.website);
    }
  }

  Widget _buildUnreadBadge() {
    // Red badge for Needs Human / 1 unread, blue badge for others as in design
    final isRed = conversation.statusTag.toLowerCase().contains('need');
    final color = isRed ? const Color(0xFFFF2D55) : const Color(0xFF0075FF);

    return Container(
      width: 20.r,
      height: 20.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Text(
        '${conversation.unreadCount}',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildStatusPill(String status) {
    Color bg;
    Color border;
    Color text;

    final lower = status.toLowerCase();
    if (lower.contains('ai')) {
      bg = const Color(0xFF093626);
      border = const Color(0xFF0E5038);
      text = const Color(0xFF2FE5A7);
    } else if (lower.contains('need')) {
      bg = const Color(0xFF38101A);
      border = const Color(0xFF5A1926);
      text = const Color(0xFFFF3B5C);
    } else if (lower.contains('human')) {
      bg = const Color(0xFF0B294A);
      border = const Color(0xFF123E6C);
      text = const Color(0xFF2997FF);
    } else {
      bg = const Color(0xFF112233);
      border = const Color(0xFF1B3248);
      text = const Color(0xFF88A0B8);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.5.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: border, width: 0.8),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 10.5.sp,
          fontWeight: FontWeight.w500,
          color: text,
        ),
      ),
    );
  }

  Widget _buildCategoryPill(String category) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.5.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2235),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: const Color(0xFF15334E), width: 0.8),
      ),
      child: Text(
        category,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 10.5.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF8AA4C0),
        ),
      ),
    );
  }
}
