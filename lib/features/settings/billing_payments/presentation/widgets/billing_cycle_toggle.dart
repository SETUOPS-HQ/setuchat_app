import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class BillingCycleToggle extends StatelessWidget {
  final bool isYearly;
  final ValueChanged<bool> onToggle;

  const BillingCycleToggle({
    super.key,
    required this.isYearly,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081320),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: const Color(0xFF14273C),
          width: 0.8.r,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Monthly option
          GestureDetector(
            onTap: () => onToggle(false),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: !isYearly ? const Color(0xFF122436) : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
                border: !isYearly
                    ? Border.all(color: const Color(0xFF1F3D5C), width: 0.8.r)
                    : null,
              ),
              child: Text(
                'Monthly',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: !isYearly ? FontWeight.w600 : FontWeight.w500,
                  color: !isYearly ? Colors.white : Colors.white60,
                ),
              ),
            ),
          ),

          UIHelper.horizontalSpace(4.w),

          // Yearly option with Save ~15% badge
          GestureDetector(
            onTap: () => onToggle(true),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isYearly ? const Color(0xFF122436) : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
                border: isYearly
                    ? Border.all(color: const Color(0xFF00E5A3), width: 0.8.r)
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Yearly',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5.sp,
                      fontWeight: isYearly ? FontWeight.w600 : FontWeight.w500,
                      color: isYearly ? Colors.white : Colors.white60,
                    ),
                  ),
                  UIHelper.horizontalSpace(6.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF063B2C),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: const Color(0xFF00E5A3),
                        width: 0.7.r,
                      ),
                    ),
                    child: Text(
                      'Save ~15%',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF00E5A3),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
