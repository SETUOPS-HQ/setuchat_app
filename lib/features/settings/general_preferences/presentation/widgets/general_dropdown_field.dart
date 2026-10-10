import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class GeneralDropdownField extends StatelessWidget {
  final String label;
  final String subtitle;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const GeneralDropdownField({
    super.key,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.5.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        UIHelper.verticalSpace(2.h),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.55),
            height: 1.35,
          ),
        ),
        UIHelper.verticalSpace(8.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            color: const Color(0xFF060E18),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: const Color(0xFF162B40),
              width: 0.8.r,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: items.contains(value) ? value : items.first,
              isExpanded: true,
              dropdownColor: const Color(0xFF0B1726),
              borderRadius: BorderRadius.circular(12.r),
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.white70,
                size: 20.sp,
              ),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              items: items.map((String item) {
                final isSelected = item == value;
                return DropdownMenuItem<String>(
                  value: item,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          item,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.5.sp,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: isSelected
                                ? const Color(0xFF00C7F2)
                                : Colors.white,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.check_rounded,
                          color: const Color(0xFF00C7F2),
                          size: 16.sp,
                        ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
