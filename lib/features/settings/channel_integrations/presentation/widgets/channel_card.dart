import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/channel_models.dart';

class ChannelCard extends StatelessWidget {
  final ChannelType type;
  final String title;
  final String description;
  final String iconPath;
  final Color iconColor;
  final String badgeText;
  final Color badgeColor;
  final bool isConnected;
  final String? connectedPageName;
  final VoidCallback onPrimaryAction;
  final VoidCallback? onSecondaryAction;
  final VoidCallback? onDisconnect;

  const ChannelCard({
    super.key,
    required this.type,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.iconColor,
    required this.badgeText,
    required this.badgeColor,
    this.isConnected = false,
    this.connectedPageName,
    required this.onPrimaryAction,
    this.onSecondaryAction,
    this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isConnected
              ? const Color(0xFF00E5A3).withValues(alpha: 0.3)
              : const Color(0xFF14273E),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Brand SVG Icon & Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: iconColor.withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                padding: EdgeInsets.all(9.r),
                child: SvgPicture.asset(
                  iconPath,
                  width: 24.r,
                  height: 24.r,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: badgeColor.withValues(alpha: 0.3),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isConnected) ...[
                      Container(
                        width: 6.r,
                        height: 6.r,
                        decoration: BoxDecoration(
                          color: badgeColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      UIHelper.horizontalSpace(5.w),
                    ],
                    Text(
                      badgeText,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: badgeColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // Channel Name
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15.5.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.2,
            ),
          ),

          UIHelper.verticalSpace(6.h),

          // Description
          Text(
            description,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.65),
              height: 1.45,
            ),
          ),

          // Connected Page Display Box (if applicable)
          if (isConnected && connectedPageName != null) ...[
            UIHelper.verticalSpace(12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
              decoration: BoxDecoration(
                color: const Color(0xFF040A12),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: const Color(0xFF1B3654),
                  width: 0.8,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: const Color(0xFF00E5A3),
                    size: 16.sp,
                  ),
                  UIHelper.horizontalSpace(8.w),
                  Expanded(
                    child: Text(
                      connectedPageName!,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],

          UIHelper.verticalSpace(16.h),

          // Actions
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    switch (type) {
      case ChannelType.messenger:
        if (isConnected) {
          return Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onPrimaryAction,
                  icon: Icon(Icons.add_rounded, size: 17.sp, color: const Color(0xFF00C7F2)),
                  label: Text(
                    'Connect Another Page',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF00C7F2),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C7F2).withValues(alpha: 0.08),
                    side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                ),
              ),
              UIHelper.verticalSpace(8.h),
              Row(
                children: [
                  if (onSecondaryAction != null)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onSecondaryAction,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFF0C1D2F),
                          side: const BorderSide(color: Color(0xFF19324C), width: 0.8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 9.h),
                        ),
                        child: Text(
                          'Manual Token',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  if (onSecondaryAction != null && onDisconnect != null)
                    UIHelper.horizontalSpace(8.w),
                  if (onDisconnect != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDisconnect,
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          size: 15.sp,
                          color: const Color(0xFFFF5252),
                        ),
                        label: Text(
                          'Disconnect',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFFF5252),
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5252).withValues(alpha: 0.08),
                          side: BorderSide(
                            color: const Color(0xFFFF5252).withValues(alpha: 0.4),
                            width: 0.8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 9.h),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        } else {
          return Column(
            children: [
              _buildGradientButton(
                title: '1-Click Connect',
                iconWidget: SvgPicture.asset(
                  Assets.icons.messenger,
                  width: 16.r,
                  height: 16.r,
                ),
                colors: const [Color(0xFF0084FF), Color(0xFF00C7F2)],
                onTap: onPrimaryAction,
              ),
              if (onSecondaryAction != null) ...[
                UIHelper.verticalSpace(8.h),
                _buildSecondaryButton('Manual Token Setup', onSecondaryAction!),
              ],
            ],
          );
        }

      case ChannelType.instagram:
        return Column(
          children: [
            _buildGradientButton(
              title: isConnected ? 'Connected (Re-auth)' : '1-Click Connect',
              iconWidget: SvgPicture.asset(
                Assets.icons.instagram,
                width: 16.r,
                height: 16.r,
              ),
              colors: const [
                Color(0xFFF58529),
                Color(0xFFDD2A7B),
                Color(0xFF8134AF),
              ],
              onTap: onPrimaryAction,
            ),
            if (onSecondaryAction != null) ...[
              UIHelper.verticalSpace(8.h),
              _buildSecondaryButton('Manual Token Setup', onSecondaryAction!),
            ],
          ],
        );

      case ChannelType.whatsapp:
        return Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onPrimaryAction,
                icon: SvgPicture.asset(
                  Assets.icons.whatsapp,
                  width: 17.r,
                  height: 17.r,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
                label: Text(
                  isConnected ? 'Connected (Re-auth)' : '1-Click Connect',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 11.h),
                  elevation: 0,
                ),
              ),
            ),
            if (onSecondaryAction != null) ...[
              UIHelper.verticalSpace(8.h),
              _buildSecondaryButton('Manual Token Setup', onSecondaryAction!),
            ],
          ],
        );

      case ChannelType.webchat:
        return SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onPrimaryAction,
            icon: SvgPicture.asset(
              Assets.icons.website,
              width: 16.r,
              height: 16.r,
            ),
            label: Text(
              'Embed Widget Code',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF00C7F2),
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: const Color(0xFF00C7F2).withValues(alpha: 0.08),
              side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 11.h),
            ),
          ),
        );
    }
  }

  Widget _buildGradientButton({
    required String title,
    required Widget iconWidget,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      height: 42.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: colors.first.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10.r),
          onTap: onTap,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                iconWidget,
                UIHelper.horizontalSpace(8.w),
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFF0C1D2F),
          side: const BorderSide(color: Color(0xFF19324C), width: 0.8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 9.h),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white70,
          ),
        ),
      ),
    );
  }
}
