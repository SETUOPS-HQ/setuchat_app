import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/constants/text_font_style.dart';
import 'package:setuchat/gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String btnName;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? bgColor;
  final Color? boderColor;
  final Color? fontColor;
  final double? height;
  final double? width;
  final double? fontSize;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.btnName,
    this.textStyle,
    this.borderRadius,
    this.bgColor,
    this.height,
    this.width,
    this.fontSize,
    this.fontColor, this.boderColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? 200.w,
        height: height ?? 36.h,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
        decoration: ShapeDecoration(
          color: bgColor ?? AppColors.c000000,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            side: BorderSide(color: boderColor ?? AppColors.c303030),
          ),
        ),
        child: FittedBox(
          child: Text(
            btnName,
            style: textStyle ?? TextFontStyle.headline14w500c303030Inter,
          ),
        ),
      ),
    );
  }
}
