import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/courier_models.dart';

class CourierProviderCard extends StatelessWidget {
  final CourierProvider provider;
  final String title;
  final String description;
  final String primaryButtonLabel;
  final bool isConfigured;
  final bool isTesting;
  final Color brandColor;
  final Widget brandIcon;
  final VoidCallback onConfigure;
  final VoidCallback onTestConnection;

  const CourierProviderCard({
    super.key,
    required this.provider,
    required this.title,
    required this.description,
    required this.primaryButtonLabel,
    required this.isConfigured,
    required this.isTesting,
    required this.brandColor,
    required this.brandIcon,
    required this.onConfigure,
    required this.onTestConnection,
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
          color: isConfigured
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
          // Top Row: Brand Icon & Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: brandColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: brandColor.withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                alignment: Alignment.center,
                child: brandIcon,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isConfigured
                      ? const Color(0xFF00E5A3).withValues(alpha: 0.12)
                      : const Color(0xFF132338),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isConfigured
                        ? const Color(0xFF00E5A3).withValues(alpha: 0.3)
                        : const Color(0xFF1B324E),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isConfigured) ...[
                      Container(
                        width: 5.r,
                        height: 5.r,
                        decoration: const BoxDecoration(
                          color: Color(0xFF00E5A3),
                          shape: BoxShape.circle,
                        ),
                      ),
                      UIHelper.horizontalSpace(5.w),
                    ],
                    Text(
                      isConfigured ? 'Configured' : 'Not Configured',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: isConfigured
                            ? const Color(0xFF00E5A3)
                            : Colors.white54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // Title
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

          UIHelper.verticalSpace(16.h),

          // Action 1: Setup / Edit button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onConfigure,
              icon: Icon(
                Icons.settings_outlined,
                size: 15.sp,
                color: brandColor,
              ),
              label: Text(
                primaryButtonLabel,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: brandColor,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: brandColor.withValues(alpha: 0.08),
                side: BorderSide(color: brandColor.withValues(alpha: 0.5), width: 0.8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
            ),
          ),

          UIHelper.verticalSpace(8.h),

          // Action 2: Test Connection button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: isTesting ? null : onTestConnection,
              icon: isTesting
                  ? SizedBox(
                      width: 13.r,
                      height: 13.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white70),
                      ),
                    )
                  : Icon(
                      Icons.bolt_rounded,
                      size: 15.sp,
                      color: isConfigured ? const Color(0xFFFFB300) : Colors.white38,
                    ),
              label: Text(
                isTesting ? 'Testing...' : 'Test Connection',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w500,
                  color: isConfigured ? Colors.white70 : Colors.white38,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFF0C1D2F),
                side: const BorderSide(color: Color(0xFF19324C), width: 0.8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 9.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
