import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class PlatformChannelsCard extends StatelessWidget {
  final VoidCallback? onViewAll;

  const PlatformChannelsCard({super.key, this.onViewAll});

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
                  'Platform Channels',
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
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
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
            'Conversations across connected platforms',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.65),
            ),
          ),

          UIHelper.verticalSpace(14.h),

          // 2x2 Grid of Channels
          Row(
            children: [
              // WhatsApp
              Expanded(
                child: _buildChannelItem(
                  iconPath: Assets.icons.whatsapp,
                  channelName: 'WhatsApp',
                  count: '2',
                ),
              ),
              UIHelper.horizontalSpace(12.w),
              // Messenger
              Expanded(
                child: _buildChannelItem(
                  iconPath: Assets.icons.messenger,
                  channelName: 'Messenger',
                  count: '8',
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Row(
            children: [
              // Instagram
              Expanded(
                child: _buildChannelItem(
                  iconPath: Assets.icons.instagram,
                  channelName: 'Instagram',
                  count: '3',
                ),
              ),
              UIHelper.horizontalSpace(12.w),
              // Webchat
              Expanded(
                child: _buildChannelItem(
                  iconPath: Assets.icons.website,
                  channelName: 'Webchat',
                  count: '6',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChannelItem({
    required String iconPath,
    required String channelName,
    required String count,
  }) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081827),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFF132B42), width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(iconPath, width: 20.r, height: 20.r),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: Text(
                  channelName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(10.h),
          Text(
            count,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.1,
            ),
          ),
          UIHelper.verticalSpace(2.h),
          Text(
            'Conversation',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
