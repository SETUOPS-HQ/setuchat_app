import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/home_view_model.dart';

class CreditAndFilterRow extends StatelessWidget {
  final HomeViewModel viewModel;

  const CreditAndFilterRow({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left: Credit Count Card
        Expanded(
          child: Container(
            height: 38.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              color: const Color(0xFF081827),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF13324C),
                width: 1.r,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 20.r,
                  height: 20.r,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0C2E42),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.bolt_rounded,
                    color: const Color(0xFF00E5FF),
                    size: 14.sp,
                  ),
                ),
                UIHelper.horizontalSpace(6.w),
                Expanded(
                  child: RichText(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                      children: [
                        const TextSpan(text: 'You have '),
                        TextSpan(
                          text: '${viewModel.remainingCredits}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const TextSpan(text: ' credit left.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        UIHelper.horizontalSpace(10.w),

        // Right: Expandable Time Filter Dropdown with Fixed Width (Today, Yesterday, Last 7 days, Last 30 days)
        PopupMenuButton<String>(
          initialValue: viewModel.selectedFilter,
          onSelected: (String value) {
            viewModel.setFilter(value);
          },
          offset: Offset(0, 42.h),
          color: const Color(0xFF081827),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: const BorderSide(
              color: Color(0xFF1B3B5C),
              width: 1.0,
            ),
          ),
          itemBuilder: (BuildContext context) {
            return viewModel.filterOptions.map((String option) {
              final isSelected = viewModel.selectedFilter == option;
              return PopupMenuItem<String>(
                value: option,
                height: 40.h,
                child: Row(
                  children: [
                    if (isSelected)
                      Icon(
                        Icons.check_rounded,
                        color: const Color(0xFF00E5FF),
                        size: 16.sp,
                      )
                    else
                      SizedBox(width: 16.sp),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      option,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              );
            }).toList();
          },
          child: Container(
            width: 132.w,
            height: 38.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              color: const Color(0xFF081827),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF13324C),
                width: 1.r,
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.icons.calendarFilter,
                  width: 14.r,
                  height: 14.r,
                  colorFilter: ColorFilter.mode(
                    Colors.white.withValues(alpha: 0.8),
                    BlendMode.srcIn,
                  ),
                ),
                UIHelper.horizontalSpace(6.w),
                Expanded(
                  child: Text(
                    viewModel.selectedFilter,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.white.withValues(alpha: 0.8),
                  size: 18.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
