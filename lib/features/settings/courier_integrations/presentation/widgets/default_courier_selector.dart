import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/courier_models.dart';

class DefaultCourierSelector extends StatelessWidget {
  final CourierProvider selectedProvider;
  final ValueChanged<CourierProvider> onSelect;

  const DefaultCourierSelector({
    super.key,
    required this.selectedProvider,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildCourierOption(
          provider: CourierProvider.steadfast,
          name: 'Steadfast Courier',
          iconColor: const Color(0xFF00C7E5),
          iconWidget: _buildSteadfastEmblem(),
        ),
        UIHelper.verticalSpace(10.h),
        _buildCourierOption(
          provider: CourierProvider.pathao,
          name: 'Pathao Courier',
          iconColor: const Color(0xFFE51A24),
          iconWidget: _buildPathaoEmblem(),
        ),
        UIHelper.verticalSpace(10.h),
        _buildCourierOption(
          provider: CourierProvider.redx,
          name: 'RedX Logistics',
          iconColor: const Color(0xFFEF4444),
          iconWidget: _buildRedxEmblem(),
        ),
      ],
    );
  }

  Widget _buildCourierOption({
    required CourierProvider provider,
    required String name,
    required Color iconColor,
    required Widget iconWidget,
  }) {
    final isSelected = selectedProvider == provider;

    return InkWell(
      onTap: () => onSelect(provider),
      borderRadius: BorderRadius.circular(14.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF0C243B)
              : const Color(0xFF081422),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00C7F2)
                : const Color(0xFF14273E),
            width: isSelected ? 1.2 : 0.8,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: const Color(0xFF00C7F2).withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: iconColor.withValues(alpha: 0.3),
                  width: 0.8,
                ),
              ),
              alignment: Alignment.center,
              child: iconWidget,
            ),
            UIHelper.horizontalSpace(12.w),
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected ? const Color(0xFF00C7F2) : Colors.white,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            if (isSelected)
              Container(
                width: 22.r,
                height: 22.r,
                decoration: BoxDecoration(
                  color: const Color(0xFF00C7F2).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00C7F2),
                    width: 1.2,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.check_rounded,
                  color: const Color(0xFF00C7F2),
                  size: 14.sp,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSteadfastEmblem() {
    return Icon(
      Icons.filter_alt_rounded,
      color: const Color(0xFF00C7E5),
      size: 18.sp,
    );
  }

  Widget _buildPathaoEmblem() {
    return Icon(
      Icons.delivery_dining_rounded,
      color: const Color(0xFFE51A24),
      size: 18.sp,
    );
  }

  Widget _buildRedxEmblem() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        'REDX',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 8.5.sp,
          fontWeight: FontWeight.w900,
          color: const Color(0xFFEF4444),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
