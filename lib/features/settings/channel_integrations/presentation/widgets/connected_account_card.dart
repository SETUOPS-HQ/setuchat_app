import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/channel_models.dart';

class ConnectedAccountCard extends StatelessWidget {
  final ConnectedAccount account;
  final VoidCallback onToggleAi;
  final VoidCallback onSync;
  final VoidCallback onDisconnect;

  const ConnectedAccountCard({
    super.key,
    required this.account,
    required this.onToggleAi,
    required this.onSync,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Account Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Platform SVG Icon
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: _getPlatformColor(account.platform).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: _getPlatformColor(account.platform).withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                padding: EdgeInsets.all(8.r),
                child: SvgPicture.asset(
                  _getPlatformIconPath(account.platform),
                  width: 22.r,
                  height: 22.r,
                ),
              ),
              UIHelper.horizontalSpace(12.w),
              // Name & Platform/Status Badges
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    UIHelper.verticalSpace(4.h),
                    Wrap(
                      spacing: 6.w,
                      runSpacing: 4.h,
                      children: [
                        // Platform Tag
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF132338),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            account.platform,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        // Verified Pill
                        if (account.isVerified)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00E5A3).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(
                                color: const Color(0xFF00E5A3).withValues(alpha: 0.3),
                                width: 0.8,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 5.r,
                                  height: 5.r,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00E5A3),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                UIHelper.horizontalSpace(4.w),
                                Text(
                                  'Active & Verified',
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
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Account ID Text
          Text(
            'Account ID: ${account.accountId}',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          ),

          UIHelper.verticalSpace(12.h),

          // Divider
          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.6),
            height: 1,
            thickness: 0.8,
          ),

          UIHelper.verticalSpace(10.h),

          // Action Controls Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Sync / Refresh Button
              InkWell(
                onTap: onSync,
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1D2E),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: const Color(0xFF18324E),
                      width: 0.8,
                    ),
                  ),
                  child: Icon(
                    Icons.sync_rounded,
                    color: Colors.white70,
                    size: 17.sp,
                  ),
                ),
              ),

              UIHelper.horizontalSpace(8.w),

              // AI On / Off Toggle Pill with aiSparkle SVG Icon
              InkWell(
                onTap: onToggleAi,
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: account.isAiOn
                        ? const Color(0xFF00C7F2).withValues(alpha: 0.15)
                        : const Color(0xFF112233),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: account.isAiOn
                          ? const Color(0xFF00C7F2).withValues(alpha: 0.5)
                          : const Color(0xFF1E3A5F),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.aiSparkle,
                        width: 14.r,
                        height: 14.r,
                        colorFilter: ColorFilter.mode(
                          account.isAiOn
                              ? const Color(0xFF00C7F2)
                              : Colors.white54,
                          BlendMode.srcIn,
                        ),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      Text(
                        account.isAiOn ? 'AI On' : 'AI Off',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w600,
                          color: account.isAiOn
                              ? const Color(0xFF00C7F2)
                              : Colors.white54,
                        ),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      Container(
                        width: 6.r,
                        height: 6.r,
                        decoration: BoxDecoration(
                          color: account.isAiOn
                              ? const Color(0xFF00E5A3)
                              : Colors.white30,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // Disconnect / Delete Button
              InkWell(
                onTap: onDisconnect,
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5252).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: const Color(0xFFFF5252).withValues(alpha: 0.25),
                      width: 0.8,
                    ),
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: const Color(0xFFFF5252),
                    size: 17.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getPlatformIconPath(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return Assets.icons.messenger;
      case 'instagram':
        return Assets.icons.instagram;
      case 'whatsapp':
        return Assets.icons.whatsapp;
      default:
        return Assets.icons.website;
    }
  }

  Color _getPlatformColor(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return const Color(0xFF0084FF);
      case 'instagram':
        return const Color(0xFFE1306C);
      case 'whatsapp':
        return const Color(0xFF25D366);
      default:
        return const Color(0xFF00C7F2);
    }
  }
}
