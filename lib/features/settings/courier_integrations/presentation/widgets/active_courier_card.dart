import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/courier_models.dart';

class ActiveCourierCard extends StatelessWidget {
  final CourierProvider provider;
  final String name;
  final String credentialInfo;
  final bool isTesting;
  final VoidCallback onConfigure;
  final VoidCallback onTest;

  const ActiveCourierCard({
    super.key,
    required this.provider,
    required this.name,
    required this.credentialInfo,
    required this.isTesting,
    required this.onConfigure,
    required this.onTest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: const Color(0xFF14273E), width: 0.8),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: const Color(0xFF0C1929),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: _getCourierBorderColor(provider),
                    width: 0.8,
                  ),
                ),
                alignment: Alignment.center,
                child: _buildCourierLogo(provider),
              ),
              UIHelper.horizontalSpace(12.w),
              // Name & Active tag
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF00E5A3,
                            ).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: const Color(
                                0xFF00E5A3,
                              ).withValues(alpha: 0.3),
                              width: 0.6,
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
                                'Active',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00E5A3),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(3.h),
                    Text(
                      credentialInfo,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5.sp,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.6),
            height: 1,
            thickness: 0.8,
          ),

          UIHelper.verticalSpace(10.h),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Configure button
              OutlinedButton.icon(
                onPressed: onConfigure,
                icon: Icon(
                  Icons.tune_rounded,
                  size: 14.sp,
                  color: Colors.white70,
                ),
                label: Text(
                  'Configure',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1D2E),
                  side: const BorderSide(color: Color(0xFF18324E), width: 0.8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 7.h,
                  ),
                ),
              ),

              UIHelper.horizontalSpace(8.w),

              // Test button
              OutlinedButton.icon(
                onPressed: isTesting ? null : onTest,
                icon: isTesting
                    ? SizedBox(
                        width: 12.r,
                        height: 12.r,
                        child: const CircularProgressIndicator(
                          strokeWidth: 1.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFFFFB300),
                          ),
                        ),
                      )
                    : Icon(
                        Icons.bolt_rounded,
                        size: 15.sp,
                        color: const Color(0xFFFFB300),
                      ),
                label: Text(
                  isTesting ? 'Testing...' : 'Test',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFFFB300),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(
                    0xFFFFB300,
                  ).withValues(alpha: 0.08),
                  side: BorderSide(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.35),
                    width: 0.8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 7.h,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCourierLogo(CourierProvider provider) {
    switch (provider) {
      case CourierProvider.steadfast:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.srteadfast.image(
            width: 28.r,
            height: 28.r,
            fit: BoxFit.contain,
          ),
        );
      case CourierProvider.pathao:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.pathaoCourier.image(
            width: 28.r,
            height: 28.r,
            fit: BoxFit.contain,
          ),
        );
      case CourierProvider.redx:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.redx.image(
            width: 30.r,
            height: 30.r,
            fit: BoxFit.contain,
          ),
        );
    }
  }

  Color _getCourierBorderColor(CourierProvider provider) {
    switch (provider) {
      case CourierProvider.steadfast:
        return const Color(0xFF00C7E5).withValues(alpha: 0.4);
      case CourierProvider.pathao:
        return const Color(0xFFE51A24).withValues(alpha: 0.4);
      case CourierProvider.redx:
        return const Color(0xFFEF4444).withValues(alpha: 0.4);
    }
  }
}
