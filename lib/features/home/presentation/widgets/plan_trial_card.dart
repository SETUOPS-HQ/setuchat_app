import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/home_view_model.dart';

class PlanTrialCard extends StatelessWidget {
  final HomeViewModel viewModel;
  final VoidCallback? onReactivateTap;

  const PlanTrialCard({
    super.key,
    required this.viewModel,
    this.onReactivateTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExpired = viewModel.isTrialExpired;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF071524),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF10283C),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header Row: Lightning Icon + (Title & Badge) + Subtitle
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cyan/Teal Bolt Icon Container
              Container(
                width: 36.r,
                height: 36.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF092436),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: const Color(0xFF103E58),
                    width: 0.8,
                  ),
                ),
                child: Icon(
                  Icons.bolt_rounded,
                  color: const Color(0xFF00E5FF),
                  size: 20.sp,
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              // Title, Badge, and Subtitle Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title & Pill Badge Row
                    Row(
                      children: [
                        Text(
                          'Free Trial',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14.5.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: isExpired
                                ? const Color(0xFF33141F)
                                : const Color(0xFF0B2822),
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(
                              color: isExpired
                                  ? const Color(0xFF5E1E2C)
                                  : const Color(0xFF124D3E),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            isExpired
                                ? 'TRIAL_EXPIRED'
                                : '${viewModel.trialDaysLeft} days left',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              color: isExpired
                                  ? const Color(0xFFFF4D6D)
                                  : const Color(0xFF00E5A3),
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(3.h),

                    // Subtitle
                    Text(
                      isExpired
                          ? 'Trial expired — AI auto-reply paused'
                          : 'AI Auto reply Activated',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w400,
                        color: isExpired
                            ? Colors.white.withValues(alpha: 0.65)
                            : const Color(0xFF00E5A3),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          // 2. Footer Row: Quota Progress Bar + Optional "Reactivate Plan →" Button
          Row(
            children: [
              // Quota Section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Quota',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                        Text(
                          viewModel.quotaUsagePercent,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(5.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3.r),
                      child: LinearProgressIndicator(
                        value: viewModel.quotaUsage,
                        minHeight: 4.h,
                        backgroundColor: const Color(0xFF102435),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isExpired
                              ? const Color(0xFF00E5FF)
                              : const Color(0xFF00E5A3),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // If expired, show "Reactivate Plan →" button on the right
              if (isExpired) ...[
                UIHelper.horizontalSpace(12.w),
                GestureDetector(
                  onTap: onReactivateTap ?? () {},
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFF2A54),
                          Color(0xFFFF4D6D),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: const Color(0xFFFF708D).withValues(alpha: 0.4),
                        width: 1.r,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFFFF2A54).withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Reactivate Plan',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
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
            ],
          ),
        ],
      ),
    );
  }
}
