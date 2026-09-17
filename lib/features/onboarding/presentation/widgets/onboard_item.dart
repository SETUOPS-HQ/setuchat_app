import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/onboard_model.dart';

class OnboardItem extends StatelessWidget {
  final OnboardModel model;

  const OnboardItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustration Image (Adapts responsively to available height)
            Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Image.asset(
                    model.imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.image_outlined,
                          color: Colors.white24,
                          size: 64.sp,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(16.h),

            // Title Line 1 (White)
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                model.titleLine1,
                style: TextFontStyle.headline28w700c303030Poppins.copyWith(
                  fontSize: 36.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.15,
                ),
              ),
            ),
            UIHelper.verticalSpace(4.h),

            // Title Line 2 (Gradient: 0C8DF8 to 06C8F7)
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.c0C8DF8, AppColors.c06C8F7],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(bounds),
                child: Text(
                  model.titleLine2,
                  style: TextFontStyle.headline28w700c303030Poppins.copyWith(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.15,
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(6.h),

            // Subtitle
            Text(
              model.subtitle,
              style: TextFontStyle.headline14w400c303030Poppins.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.85),
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
