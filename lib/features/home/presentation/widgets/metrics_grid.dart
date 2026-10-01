import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class MetricsGrid extends StatelessWidget {
  final VoidCallback? onSolvedByAiView;
  final VoidCallback? onSolvedByHumanView;
  final VoidCallback? onBookingRevenueView;
  final VoidCallback? onTotalClientsView;

  const MetricsGrid({
    super.key,
    this.onSolvedByAiView,
    this.onSolvedByHumanView,
    this.onBookingRevenueView,
    this.onTotalClientsView,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Row 1: Solved by Ai & Solved by Human
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Card 1: Solved by Ai
              Expanded(
                child: _buildMetricCard(
                  bgColor: const Color(0xFF071B20),
                  borderColor: const Color(0xFF0B3F38),
                  iconWidget: Container(
                    width: 28.r,
                    height: 28.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A3C32),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.navAiAgent,
                      width: 16.r,
                      height: 16.r,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF00E5A3),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: 'Solved by Ai',
                  value: '10',
                  subtitle: '+ 80% Auto-pilot resolution',
                  subtitleColor: const Color(0xFF00E5A3),
                  progressValue: 0.80,
                  progressColor: const Color(0xFF00E5A3),
                  progressTrackColor: const Color(0xFF0D3328),
                  onViewTap: onSolvedByAiView,
                ),
              ),

              UIHelper.horizontalSpace(12.w),

              // Card 2: Solved by Human
              Expanded(
                child: _buildMetricCard(
                  bgColor: const Color(0xFF1E190E),
                  borderColor: const Color(0xFF453416),
                  iconWidget: Container(
                    width: 28.r,
                    height: 28.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF453313),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.humanUser,
                      width: 16.r,
                      height: 16.r,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFFFB74D),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: 'Solved by Human',
                  value: '5',
                  subtitle: '+ 60% Handover rate',
                  subtitleColor: const Color(0xFFFFB74D),
                  progressValue: 0.60,
                  progressColor: const Color(0xFFFFB74D),
                  progressTrackColor: const Color(0xFF382910),
                  onViewTap: onSolvedByHumanView,
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(12.h),

        // Row 2: Booking & Revenue & Total Clients
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Card 3: Booking & Revenue
              Expanded(
                child: _buildMetricCard(
                  bgColor: const Color(0xFF18152D),
                  borderColor: const Color(0xFF352B62),
                  iconWidget: Container(
                    width: 28.r,
                    height: 28.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF32285C),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.bookingCal,
                      width: 16.r,
                      height: 16.r,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFB388FF),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: 'Booking & Revenue',
                  value: 'TK 15000',
                  subtitle: '2 Client booking recorded',
                  subtitleColor: const Color(
                    0xFFB388FF,
                  ).withValues(alpha: 0.85),
                  onViewTap: onBookingRevenueView,
                ),
              ),

              UIHelper.horizontalSpace(12.w),

              // Card 4: Total Clients
              Expanded(
                child: _buildMetricCard(
                  bgColor: const Color(0xFF081B2B),
                  borderColor: const Color(0xFF133B5F),
                  iconWidget: Container(
                    width: 28.r,
                    height: 28.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F395F),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.clientsGroup,
                      width: 16.r,
                      height: 16.r,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF29B6F6),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: 'Total Clients',
                  value: '15',
                  subtitle: 'Unique reach across channels',
                  subtitleColor: Colors.white.withValues(alpha: 0.65),
                  onViewTap: onTotalClientsView,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required Color bgColor,
    required Color borderColor,
    required Widget iconWidget,
    required String title,
    required String value,
    required String subtitle,
    required Color subtitleColor,
    double? progressValue,
    Color? progressColor,
    Color? progressTrackColor,
    VoidCallback? onViewTap,
  }) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor, width: 1.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Row: Icon + Interactive "View" Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              iconWidget,
              GestureDetector(
                onTap: onViewTap ?? () {},
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.20),
                      width: 1.r,
                    ),
                  ),
                  child: Text(
                    'View',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // 2. Middle Content: Title, Value, Subtitle
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          UIHelper.verticalSpace(3.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.1,
              ),
            ),
          ),
          UIHelper.verticalSpace(3.h),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              color: subtitleColor,
            ),
          ),

          UIHelper.verticalSpace(10.h),

          // 3. Bottom Progress Bar slot (Uniform 5.h height across all 4 cards)
          SizedBox(
            height: 5.h,
            child: progressValue != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(4.r),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      minHeight: 5.h,
                      backgroundColor: progressTrackColor ?? Colors.white12,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        progressColor ?? Colors.blue,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
