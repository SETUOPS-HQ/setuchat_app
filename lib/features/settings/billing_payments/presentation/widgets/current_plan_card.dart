import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/features/settings/billing_payments/view_models/billing_payments_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'quota_usage_grid.dart';

class CurrentPlanCard extends StatelessWidget {
  final BillingPaymentsViewModel viewModel;
  final VoidCallback onReactivate;

  const CurrentPlanCard({
    super.key,
    required this.viewModel,
    required this.onReactivate,
  });

  @override
  Widget build(BuildContext context) {
    final bool isTrialExpired = viewModel.currentPlanStatus == 'TRIAL_EXPIRED';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF091624),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isTrialExpired
              ? const Color(0xFF882030).withValues(alpha: 0.6)
              : const Color(0xFF152A3F),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Tag & Status Pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'CURRENT PLAN',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF7C90A2),
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isTrialExpired
                      ? const Color(0xFF38121A)
                      : const Color(0xFF0A3324),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isTrialExpired
                        ? const Color(0xFFFF4D6D)
                        : const Color(0xFF00E5A3),
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  viewModel.currentPlanStatus,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: isTrialExpired
                        ? const Color(0xFFFF6B81)
                        : const Color(0xFF00E5A3),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          // 2. Plan Name and Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: viewModel.currentPlanName,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: Padding(
                          padding: EdgeInsets.only(left: 8.w),
                          child: Text(
                            '৳${_formatPrice(viewModel.currentPlanPrice)}/mo',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(6.h),

          // 3. Plan Tagline/Description
          Text(
            viewModel.currentPlanDescription,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white60,
              height: 1.4,
            ),
          ),

          UIHelper.verticalSpace(14.h),

          // 4. Action Row (Refresh + Reactivate Button)
          Row(
            children: [
              // Refresh button
              InkWell(
                onTap: viewModel.isRefreshing ? null : viewModel.refreshStatus,
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1D2C),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF1B354F),
                      width: 0.8.r,
                    ),
                  ),
                  child: Center(
                    child: viewModel.isRefreshing
                        ? SizedBox(
                            width: 16.r,
                            height: 16.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF00C7F2),
                            ),
                          )
                        : Icon(
                            Icons.sync_rounded,
                            color: Colors.white70,
                            size: 19.sp,
                          ),
                  ),
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              // Reactivate Workspace button
              Expanded(
                child: AccountGradientButton(
                  text: 'Reactivate Workspace',
                  icon: Icons.arrow_forward_rounded,
                  height: 40.h,
                  onTap: onReactivate,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          // 5. Divider
          Container(
            height: 1.h,
            color: const Color(0xFF14273A),
          ),

          UIHelper.verticalSpace(14.h),

          // 6. Quota Usage Grid
          QuotaUsageGrid(quota: viewModel.quota),
        ],
      ),
    );
  }

  String _formatPrice(int price) {
    if (price >= 1000) {
      final s = price.toString();
      final thousands = s.substring(0, s.length - 3);
      final lastThree = s.substring(s.length - 3);
      return '$thousands,$lastThree';
    }
    return price.toString();
  }
}
