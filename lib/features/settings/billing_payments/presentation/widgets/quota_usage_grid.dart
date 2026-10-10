import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/billing_payments/models/workspace_quota_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class QuotaUsageGrid extends StatelessWidget {
  final WorkspaceQuotaModel quota;

  const QuotaUsageGrid({
    super.key,
    required this.quota,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildQuotaCard(
                title: 'Monthly AI Messages',
                titleIcon: Icons.bolt_rounded,
                titleIconColor: const Color(0xFF00C7F2),
                percentageText: '${(quota.aiMessagesPercentage * 100).toInt()}%',
                progressValue: quota.aiMessagesPercentage,
                progressColor: const Color(0xFF00C7F2),
                leftSubText: '${quota.aiMessagesUsed} used',
                rightSubText: '${_formatNumber(quota.aiMessagesCap)} msgs cap',
              ),
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: _buildQuotaCard(
                title: 'Team Member Seats',
                titleIcon: Icons.people_outline_rounded,
                titleIconColor: const Color(0xFF3660ED),
                percentageText: '${quota.teamSeatsUsed}/${quota.teamSeatsCap}',
                progressValue: (quota.teamSeatsUsed / quota.teamSeatsCap).clamp(0.0, 1.0),
                progressColor: const Color(0xFF3660ED),
                leftSubText: '${quota.availableSeats} seats available',
                rightSubText: null,
              ),
            ),
          ],
        ),
        UIHelper.verticalSpace(10.h),
        Row(
          children: [
            Expanded(
              child: _buildQuotaCard(
                title: 'Catalog Products',
                titleIcon: Icons.shopping_bag_outlined,
                titleIconColor: const Color(0xFF00E5A3),
                percentageText: '${quota.catalogProductsUsed}/∞',
                progressValue: 0.15,
                progressColor: const Color(0xFF00E5A3),
                leftSubText: 'Unlimited products',
                rightSubText: null,
              ),
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: _buildQuotaCard(
                title: 'Knowledge Sources',
                titleIcon: Icons.library_books_outlined,
                titleIconColor: const Color(0xFF8B5CF6),
                percentageText: '${quota.knowledgeSourcesUsed}/${quota.knowledgeSourcesCap}',
                progressValue: quota.knowledgeSourcesUsed / quota.knowledgeSourcesCap,
                progressColor: const Color(0xFF8B5CF6),
                leftSubText: 'Websites & PDFs',
                rightSubText: null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuotaCard({
    required String title,
    required IconData titleIcon,
    required Color titleIconColor,
    required String percentageText,
    required double progressValue,
    required Color progressColor,
    required String leftSubText,
    String? rightSubText,
  }) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFF071422),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFF13283E),
          width: 0.8.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(titleIcon, color: titleIconColor, size: 14.sp),
              UIHelper.horizontalSpace(5.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                  ),
                ),
              ),
              UIHelper.horizontalSpace(4.w),
              Text(
                percentageText,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(8.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(3.r),
            child: LinearProgressIndicator(
              value: progressValue,
              backgroundColor: const Color(0xFF0F2338),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              minHeight: 4.5.h,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  leftSubText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white54,
                  ),
                ),
              ),
              if (rightSubText != null) ...[
                UIHelper.horizontalSpace(4.w),
                Text(
                  rightSubText,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white54,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000) {
      final formatted = (number / 1000).toStringAsFixed(0);
      return '${formatted},000';
    }
    return number.toString();
  }
}
