import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';

class CourierSetupDialog extends StatelessWidget {
  const CourierSetupDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const CourierSetupDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F1722),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        border: Border.all(
          color: const Color(0xFF1E2F44),
          width: 1.r,
        ),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 28.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          UIHelper.verticalSpace(16.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Courier Setup',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(
                  Icons.close_rounded,
                  color: Colors.white.withValues(alpha: 0.6),
                  size: 20.sp,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'Connect third-party courier APIs for automatic tracking and one-tap order booking.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.60),
            ),
          ),
          UIHelper.verticalSpace(16.h),

          _buildCourierCard(
            title: 'Steadfast Courier',
            status: 'Connected',
            isConfigured: true,
            dotColor: const Color(0xFF00C7E5),
          ),
          UIHelper.verticalSpace(10.h),
          _buildCourierCard(
            title: 'Pathao Courier',
            status: 'Not Configured',
            isConfigured: false,
            dotColor: const Color(0xFFFF5252),
          ),
          UIHelper.verticalSpace(10.h),
          _buildCourierCard(
            title: 'RedX Courier',
            status: 'Not Configured',
            isConfigured: false,
            dotColor: const Color(0xFFFF5252),
          ),
        ],
      ),
    );
  }

  Widget _buildCourierCard({
    required String title,
    required String status,
    required bool isConfigured,
    required Color dotColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF162232),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFF22354B),
          width: 1.r,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 10.r,
                  height: 10.r,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                UIHelper.horizontalSpace(10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        status,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: isConfigured
                              ? const Color(0xFF00E5A3)
                              : Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          UIHelper.horizontalSpace(10.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: isConfigured
                  ? const Color(0xFF0A3326)
                  : const Color(0xFF0E253A),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isConfigured
                    ? const Color(0xFF135A43)
                    : const Color(0xFF1E466E),
                width: 0.8.r,
              ),
            ),
            child: Text(
              isConfigured ? 'Edit Keys' : 'Configure',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: isConfigured
                    ? const Color(0xFF00E5A3)
                    : const Color(0xFF00B4FF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
