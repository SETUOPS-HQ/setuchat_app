import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class ActiveSupportStaffCard extends StatelessWidget {
  final VoidCallback? onViewAll;

  const ActiveSupportStaffCard({
    super.key,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF071421),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFF10273D), width: 1.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Title + Subtitle + "View All"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Active Support Staff',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onViewAll ?? () {},
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F263C),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: const Color(0xFF225280),
                      width: 1.r,
                    ),
                  ),
                  child: Text(
                    'View All',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(3.h),
          Text(
            'Team members currently handling chats',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.65),
            ),
          ),

          UIHelper.verticalSpace(14.h),

          // Staff 1: Mahmudul Rahman
          _buildStaffTile(
            avatarWidget: ClipRRect(
              borderRadius: BorderRadius.circular(100.r),
              child: Image.asset(
                Assets.images.user.path,
                width: 36.r,
                height: 36.r,
                fit: BoxFit.cover,
              ),
            ),
            name: 'Mahmudur Rahman',
            status: 'Online',
            chatCount: '0/10 chats',
          ),

          UIHelper.verticalSpace(10.h),

          // Staff 2: SetuChat Administrator
          _buildStaffTile(
            avatarWidget: Container(
              width: 36.r,
              height: 36.r,
              decoration: const BoxDecoration(
                color: Color(0xFF122C42),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                'S',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            name: 'SetuChat Administrator',
            status: 'Online',
            chatCount: '0/10 chats',
          ),
        ],
      ),
    );
  }

  Widget _buildStaffTile({
    required Widget avatarWidget,
    required String name,
    required String status,
    required String chatCount,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF091B2A),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFF132B42), width: 0.8),
      ),
      child: Row(
        children: [
          // Avatar
          avatarWidget,
          UIHelper.horizontalSpace(10.w),

          // Name & Status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(2.h),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7.r,
                      height: 7.r,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00E5A3),
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      status,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF00E5A3),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Chat count & chevron
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                chatCount,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
              UIHelper.horizontalSpace(4.w),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.white.withValues(alpha: 0.6),
                size: 18.sp,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
