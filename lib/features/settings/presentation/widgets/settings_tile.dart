import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badgeText;
  final Color? badgeColor;
  final bool isDestructive;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badgeText,
    this.badgeColor,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        splashColor: isDestructive
            ? const Color(0xFFFF5252).withValues(alpha: 0.12)
            : iconColor.withValues(alpha: 0.12),
        highlightColor: isDestructive
            ? const Color(0xFFFF5252).withValues(alpha: 0.06)
            : iconColor.withValues(alpha: 0.06),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              // 1. Icon Container
              Container(
                width: 38.r,
                height: 38.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDestructive
                      ? const Color(0xFF381216)
                      : iconColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: isDestructive
                        ? const Color(0xFFFF5252).withValues(alpha: 0.35)
                        : iconColor.withValues(alpha: 0.30),
                    width: 0.8.r,
                  ),
                ),
                child: Icon(
                  icon,
                  size: 19.sp,
                  color: isDestructive ? const Color(0xFFFF5252) : iconColor,
                ),
              ),

              UIHelper.horizontalSpace(12.w),

              // 2. Title & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w600,
                        color: isDestructive
                            ? const Color(0xFFFF5252)
                            : Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                    UIHelper.verticalSpace(2.h),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: isDestructive
                            ? const Color(0xFFFF5252).withValues(alpha: 0.70)
                            : Colors.white.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.horizontalSpace(8.w),

              // 3. Optional Badge
              if (badgeText != null) ...[
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: (badgeColor ?? iconColor).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: (badgeColor ?? iconColor).withValues(alpha: 0.4),
                      width: 0.8.r,
                    ),
                  ),
                  child: Text(
                    badgeText!,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: badgeColor ?? iconColor,
                    ),
                  ),
                ),
                UIHelper.horizontalSpace(6.w),
              ],

              // 4. Trailing Arrow
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12.sp,
                color: isDestructive
                    ? const Color(0xFFFF5252).withValues(alpha: 0.5)
                    : Colors.white24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
