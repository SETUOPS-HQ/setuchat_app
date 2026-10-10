import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/features/settings/billing_payments/models/pricing_plan_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class PricingPlanCard extends StatelessWidget {
  final PricingPlanModel plan;
  final bool isYearly;
  final VoidCallback onUpgrade;

  const PricingPlanCard({
    super.key,
    required this.plan,
    required this.isYearly,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    final int displayPrice = plan.priceForCycle(isYearly);
    final bool isHighlighted = plan.isPopular;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isHighlighted
              ? const Color(0xFF00C7F2)
              : const Color(0xFF162A3E),
          width: isHighlighted ? 1.4.r : 0.8.r,
        ),
        boxShadow: [
          if (isHighlighted)
            BoxShadow(
              color: const Color(0xFF00C7F2).withValues(alpha: 0.18),
              blurRadius: 20,
              offset: const Offset(0, 6),
            )
          else
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 18.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Tier Title
                Text(
                  plan.title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),

                UIHelper.verticalSpace(6.h),

                // 2. Tagline
                Text(
                  plan.tagline,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white60,
                    height: 1.4,
                  ),
                ),

                UIHelper.verticalSpace(14.h),

                // 3. Price Display
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '৳${_formatPrice(displayPrice)}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    UIHelper.horizontalSpace(6.w),
                    Text(
                      '/ month',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),

                if (isYearly) ...[
                  UIHelper.verticalSpace(3.h),
                  Text(
                    '৳${_formatPrice(plan.totalYearlyPrice())} BDT billed per year (Save 15%)',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF00E5A3),
                    ),
                  ),
                ],

                UIHelper.verticalSpace(16.h),

                // Divider line
                Container(
                  height: 0.8.h,
                  color: const Color(0xFF13283E),
                ),

                UIHelper.verticalSpace(14.h),

                // 4. Feature List
                ...plan.features.map(
                  (feature) => Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 18.r,
                          height: 18.r,
                          decoration: BoxDecoration(
                            color: isHighlighted
                                ? const Color(0xFF00C7F2).withValues(alpha: 0.15)
                                : const Color(0xFF14304A),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 13.sp,
                            color: isHighlighted
                                ? const Color(0xFF00C7F2)
                                : const Color(0xFF06DEB7),
                          ),
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Expanded(
                          child: Text(
                            feature,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                // 5. Upgrade Action Button
                if (isHighlighted)
                  AccountGradientButton(
                    text: '${plan.buttonLabel} →',
                    height: 44.h,
                    onTap: onUpgrade,
                  )
                else
                  GestureDetector(
                    onTap: onUpgrade,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: double.infinity,
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1D2C),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: const Color(0xFF1E3A54),
                          width: 0.9.r,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              plan.buttonLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.5.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 15.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // "MOST POPULAR" Pill Floating on Top
          if (isHighlighted)
            Positioned(
              top: -12.h,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00A3E0),
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00C7F2).withValues(alpha: 0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'MOST POPULAR',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ),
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
