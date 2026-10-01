import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/notification_model.dart';

class NotificationCard extends StatelessWidget {
  final NotificationItem item;
  final VoidCallback? onTap;
  final VoidCallback? onOpenInInbox;

  const NotificationCard({
    super.key,
    required this.item,
    this.onTap,
    this.onOpenInInbox,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUnread = !item.isRead;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: double.infinity,
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: const Color(0xFF081827),
          borderRadius: BorderRadius.circular(14.r),
          // User Requirement: Unread cards have a prominent border, read cards have NO border.
          border: isUnread
              ? Border.all(
                  color: const Color(0xFF007BFF),
                  width: 1.2.r,
                )
              : null,
          boxShadow: isUnread
              ? [
                  BoxShadow(
                    color: const Color(0xFF007BFF).withValues(alpha: 0.14),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Header: Indicator Dot + Title + Tag Badge + Timestamp
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Unread (vibrant blue) or Read (subtle grey) Dot
                Container(
                  width: 7.5.r,
                  height: 7.5.r,
                  decoration: BoxDecoration(
                    color: isUnread
                        ? const Color(0xFF00A3FF)
                        : const Color(0xFF5A6E82),
                    shape: BoxShape.circle,
                  ),
                ),

                UIHelper.horizontalSpace(8.w),

                // Title + Tag Badge
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      // Escalation / Billing Tag Badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 1.5.h,
                        ),
                        decoration: BoxDecoration(
                          color: item.tagBgColor,
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(
                            color: item.tagBorderColor,
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          item.tag,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: item.tagColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                UIHelper.horizontalSpace(8.w),

                // Timestamp
                Text(
                  item.time,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(8.h),

            // 2. Notification Body / Description
            Padding(
              padding: EdgeInsets.only(left: 15.5.w),
              child: Text(
                item.description,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.75),
                  height: 1.38,
                ),
              ),
            ),

            // 3. Footer Action: "Open in Inbox →" (for inbox-related items) and "Unread" indicator
            if (item.isInboxRelated || isUnread) ...[
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.only(left: 15.5.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // User Requirement: "Open in Inbox" option only for inbox-related notifications
                    if (item.isInboxRelated)
                      GestureDetector(
                        onTap: onOpenInInbox,
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline_rounded,
                              size: 13.5.sp,
                              color: const Color(0xFF00A3FF),
                            ),
                            UIHelper.horizontalSpace(5.w),
                            Text(
                              'Open in Inbox',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00A3FF),
                              ),
                            ),
                            UIHelper.horizontalSpace(4.w),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 12.sp,
                              color: const Color(0xFF00A3FF),
                            ),
                          ],
                        ),
                      )
                    else
                      const SizedBox.shrink(),

                    // Unread text indicator on right
                    if (isUnread)
                      Text(
                        'Unread',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF00A3FF),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
