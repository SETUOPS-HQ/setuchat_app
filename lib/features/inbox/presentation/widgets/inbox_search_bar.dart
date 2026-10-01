import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/inbox_view_model.dart';

class InboxSearchBar extends StatelessWidget {
  final InboxViewModel viewModel;

  const InboxSearchBar({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      decoration: BoxDecoration(
        color: const Color(0xFF071524),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF112B44),
          width: 1.r,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.search_rounded,
            color: AppColors.c7C90A2,
            size: 20.sp,
          ),
          UIHelper.horizontalSpace(8.w),
          Expanded(
            child: TextField(
              controller: viewModel.searchController,
              onChanged: viewModel.onSearchChanged,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: 'Search customer,phone,message...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.c7C90A2,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (viewModel.searchQuery.isNotEmpty)
            GestureDetector(
              onTap: viewModel.clearSearch,
              child: Icon(
                Icons.close_rounded,
                color: AppColors.c7C90A2,
                size: 18.sp,
              ),
            ),
        ],
      ),
    );
  }
}
