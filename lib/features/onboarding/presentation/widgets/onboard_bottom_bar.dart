import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/onboarding_view_model.dart';

class OnboardBottomBar extends StatelessWidget {
  final OnboardingViewModel viewModel;

  const OnboardBottomBar({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Page count (e.g. 1/3)
          Text(
            "${viewModel.currentPage + 1}/${viewModel.items.length}",
            style: TextFontStyle.headline16w500c303030Poppins.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          UIHelper.horizontalSpace(16.w),

          // 3 Indicator Dots
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              viewModel.items.length,
              (index) {
                final bool isActive = viewModel.currentPage == index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.only(right: 8.w),
                  width: 8.r,
                  height: 8.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? AppColors.c078DFB
                        : const Color(0xFF1B2F42),
                  ),
                );
              },
            ),
          ),

          const Spacer(),

          // Action Button (Linear gradient: 107FF8 to 01D4F2)
          GestureDetector(
            onTap: () {
              if (viewModel.isLastPage) {
                NavigationService.navigateToReplacement(Routes.signinScreen);
              } else {
                viewModel.nextPage();
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 56.h,
              padding: EdgeInsets.symmetric(
                horizontal: viewModel.isLastPage ? 24.w : 0,
              ),
              constraints: BoxConstraints(
                minWidth: 56.h,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppColors.c107FF8,
                    AppColors.c01D4F2,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(
                  viewModel.isLastPage ? 30.r : 28.r,
                ),
              ),
              child: Center(
                child: viewModel.isLastPage
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Get started",
                            style: TextFontStyle.headline16w600c303030Poppins.copyWith(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ],
                      )
                    : Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 26.sp,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
