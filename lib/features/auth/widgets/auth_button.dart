import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../gen/colors.gen.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool isLoading;
  final double? height;
  final double? width;
  final double? borderRadius;

  const AuthButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.height,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = borderRadius ?? 10.r;
    final double borderThickness = 1.0.r;

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height ?? 52.h,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          gradient: const LinearGradient(
            colors: [
              AppColors.cDDDDDD,
              AppColors.c111111,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.all(borderThickness),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius - borderThickness),
            gradient: const LinearGradient(
              colors: [
                AppColors.c3660ED,
                AppColors.c06DEB7,
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22.h,
                    height: 22.h,
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.2,
                    ),
                  )
                : Text(
                    text,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
