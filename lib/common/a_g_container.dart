import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:setuchat/constants/text_font_style.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';


class AGContainer extends StatelessWidget {
  const AGContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 14.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: AppColors.c303030,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(Assets.icons.addIconBlue, width: 20.w, height: 20.h),
                UIHelper.horizontalSpace(12.w),
                Text(
                  "Sign in with Apple",
                  style: TextFontStyle.headline16w500c303030Inter.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        UIHelper.verticalSpace(12.w),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 14.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: AppColors.c303030,
              border: Border.all(color: AppColors.cADADAD),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(Assets.icons.addIconBlue, width: 20.w, height: 20.h),
                UIHelper.horizontalSpace(16.w),
                Text(
                  "Sign in with Apple",
                  style: TextFontStyle.headline16w600c303030Inter,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
