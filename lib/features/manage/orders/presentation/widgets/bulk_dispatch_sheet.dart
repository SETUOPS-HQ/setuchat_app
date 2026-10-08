import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';

class BulkDispatchSheet extends StatelessWidget {
  final Function(String courierName) onCourierSelected;

  const BulkDispatchSheet({
    super.key,
    required this.onCourierSelected,
  });

  static Future<void> show(
    BuildContext context, {
    required Function(String courierName) onCourierSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => BulkDispatchSheet(onCourierSelected: onCourierSelected),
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

          // Header
          Text(
            'SELECT COURIER:',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.50),
              letterSpacing: 0.8,
            ),
          ),
          UIHelper.verticalSpace(14.h),

          // Option 1: Default Courier (Auto)
          _buildCourierItem(
            context,
            name: 'Default Courier',
            nameColor: Colors.white,
            dotColor: Colors.transparent,
            hasAutoBadge: true,
          ),
          UIHelper.verticalSpace(12.h),

          // Option 2: Steadfast Courier (Cyan dot)
          _buildCourierItem(
            context,
            name: 'Steadfast Courier',
            nameColor: const Color(0xFF00C7E5),
            dotColor: const Color(0xFF00C7E5),
          ),
          UIHelper.verticalSpace(12.h),

          // Option 3: Pathao Courier (Coral/red dot)
          _buildCourierItem(
            context,
            name: 'Pathao Courier',
            nameColor: const Color(0xFFFF5252),
            dotColor: const Color(0xFFFF5252),
          ),
          UIHelper.verticalSpace(12.h),

          // Option 4: RedX Courier (Coral/red dot)
          _buildCourierItem(
            context,
            name: 'RedX Courier',
            nameColor: const Color(0xFFFF5252),
            dotColor: const Color(0xFFFF5252),
          ),
        ],
      ),
    );
  }

  Widget _buildCourierItem(
    BuildContext context, {
    required String name,
    required Color nameColor,
    required Color dotColor,
    bool hasAutoBadge = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          onCourierSelected(name);
        },
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFF162232),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: const Color(0xFF22354B),
              width: 1.r,
            ),
          ),
          child: Row(
            children: [
              if (dotColor != Colors.transparent) ...[
                Container(
                  width: 8.r,
                  height: 8.r,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                UIHelper.horizontalSpace(10.w),
              ],
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: nameColor,
                  ),
                ),
              ),
              if (hasAutoBadge)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    'Auto',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.70),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
