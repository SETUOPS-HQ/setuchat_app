import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class AutomationTemplateField extends StatelessWidget {
  final String title;
  final String subtitle;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final int maxLines;

  const AutomationTemplateField({
    super.key,
    required this.title,
    required this.subtitle,
    required this.initialValue,
    required this.onChanged,
    this.maxLines = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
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
        TextFormField(
          initialValue: initialValue,
          maxLines: maxLines,
          onChanged: onChanged,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.9),
            height: 1.45,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF060E18),
            contentPadding: EdgeInsets.all(12.r),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(
                color: Color(0xFF162B40),
                width: 0.8,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(
                color: Color(0xFF162B40),
                width: 0.8,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(
                color: Color(0xFF00C7F2),
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
