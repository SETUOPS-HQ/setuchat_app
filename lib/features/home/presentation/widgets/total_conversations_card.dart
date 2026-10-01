import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class TotalConversationsCard extends StatelessWidget {
  const TotalConversationsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF07192C),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF103355),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header (Icon + Title)
          Row(
            children: [
              Container(
                width: 32.r,
                height: 32.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1058FF),
                  borderRadius: BorderRadius.circular(8.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1058FF).withValues(alpha: 0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: SvgPicture.asset(
                  Assets.icons.chatTotal,
                  width: 18.r,
                  height: 18.r,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Text(
                'Total Conversations',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // 2. Middle Row: Big Count, Growth Badge, and 3 Status Chips
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Count & Percentage
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '2',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_upward_rounded,
                        color: const Color(0xFF00E5A3),
                        size: 13.sp,
                      ),
                      UIHelper.horizontalSpace(2.w),
                      Text(
                        '+ 12%',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00E5A3),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Status Chips Group: Active, Closed, Pending
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildStatusChip(
                        icon: Icons.lightbulb_outline_rounded,
                        count: '1',
                        label: 'Active',
                        color: const Color(0xFF00B4FF),
                        bgColor: const Color(0xFF0A2640),
                        borderColor: const Color(0xFF154876),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      _buildStatusChip(
                        icon: Icons.check_circle_outline_rounded,
                        count: '1',
                        label: 'Closed',
                        color: const Color(0xFF00E5A3),
                        bgColor: const Color(0xFF0A3326),
                        borderColor: const Color(0xFF135A43),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      _buildStatusChip(
                        icon: Icons.access_time_rounded,
                        count: '0',
                        label: 'Pending',
                        color: const Color(0xFFFFA726),
                        bgColor: const Color(0xFF33230A),
                        borderColor: const Color(0xFF5C4015),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // 3. Footer Row: "1 active/ 1 closed" & "View All Conversations →" button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '1 active/ 1 closed',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              GestureDetector(
                onTap: () {
                  // View all conversations action
                },
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0066FF),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: const Color(0xFF3385FF),
                      width: 1.r,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0066FF).withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'View All Conversations',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(4.w),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 13.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip({
    required IconData icon,
    required String count,
    required String label,
    required Color color,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: borderColor,
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13.sp,
            color: color,
          ),
          UIHelper.horizontalSpace(4.w),
          Text(
            count,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          UIHelper.horizontalSpace(3.w),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
