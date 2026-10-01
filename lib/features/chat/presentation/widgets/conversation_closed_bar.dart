import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';

class ConversationClosedBar extends StatelessWidget {
  final VoidCallback onReopen;

  const ConversationClosedBar({
    super.key,
    required this.onReopen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 8.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF091420),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF152F48),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Green check icon in rounded box
          Container(
            width: 34.r,
            height: 34.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF09281A),
              borderRadius: BorderRadius.circular(9.r),
              border: Border.all(
                color: const Color(0xFF13643B),
                width: 1.r,
              ),
            ),
            child: Icon(
              Icons.check_circle_outline_rounded,
              color: const Color(0xFF00E676),
              size: 19.sp,
            ),
          ),

          UIHelper.horizontalSpace(10.w),

          // 2. Title & Subtitle text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Conversation Closed',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(2.h),
                Text(
                  'This chat has been resolved. Reopen to reply.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF88A4BF),
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),

          UIHelper.horizontalSpace(8.w),

          // 3. Reopen & Accept Button
          GestureDetector(
            onTap: onReopen,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF132336),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: const Color(0xFF274B73),
                  width: 1.r,
                ),
              ),
              child: Text(
                'Reopen & Accept',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
