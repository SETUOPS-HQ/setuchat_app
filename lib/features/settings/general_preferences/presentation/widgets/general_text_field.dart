import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class GeneralTextField extends StatelessWidget {
  final String label;
  final String subtitle;
  final String initialValue;
  final String? hintText;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;

  const GeneralTextField({
    super.key,
    required this.label,
    required this.subtitle,
    required this.initialValue,
    this.hintText,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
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
        TextFormField(
          initialValue: initialValue,
          onChanged: onChanged,
          keyboardType: keyboardType,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              color: Colors.white30,
            ),
            filled: true,
            fillColor: const Color(0xFF060E18),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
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
