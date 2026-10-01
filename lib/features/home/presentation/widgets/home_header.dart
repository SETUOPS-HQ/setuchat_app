import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/home_view_model.dart';

class HomeHeader extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomeHeader({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left: User Avatar with Online Indicator and Name
        Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(100.r),
                  child: Image.asset(
                    Assets.images.user.path,
                    width: 44.r,
                    height: 44.r,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12.r,
                    height: 12.r,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00E5A3),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.scaffoldColor,
                        width: 2.r,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.horizontalSpace(12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.greeting,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.75),
                    height: 1.1,
                  ),
                ),
                UIHelper.verticalSpace(3.h),
                Text(
                  viewModel.userName,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),

        // Right: Notification Bell with Badge
        GestureDetector(
          onTap: () {
            NavigationService.navigateTo(Routes.notificationScreen);
          },
          behavior: HitTestBehavior.opaque,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1B2B),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF18324B),
                    width: 1.r,
                  ),
                ),
                child: SvgPicture.asset(
                  Assets.icons.notificationBell,
                  width: 20.r,
                  height: 20.r,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Positioned(
                top: -2.h,
                right: -2.w,
                child: Container(
                  width: 16.r,
                  height: 16.r,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF2D55),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '1',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
