import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/customers_view_model.dart';

class CustomersFilterBar extends StatelessWidget {
  final CustomersViewModel viewModel;

  const CustomersFilterBar({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Search Bar ("Search customers...")
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: const Color(0xFF091420),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xFF172B40), width: 1.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: Colors.white.withValues(alpha: 0.45),
                  size: 19.sp,
                ),
                UIHelper.horizontalSpace(8.w),
                Expanded(
                  child: TextField(
                    onChanged: viewModel.setSearchQuery,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5.sp,
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search customers...',
                      hintStyle: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: Colors.white.withValues(alpha: 0.35),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (viewModel.searchQuery.isNotEmpty)
                  GestureDetector(
                    onTap: () => viewModel.setSearchQuery(''),
                    child: Icon(
                      Icons.close_rounded,
                      color: Colors.white.withValues(alpha: 0.4),
                      size: 18.sp,
                    ),
                  ),
              ],
            ),
          ),
        ),

        UIHelper.verticalSpace(10.h),

        // 2. Filter Dropdowns Row: All Sources ▾ & VIP Tier ▾
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // 1. All Sources Dropdown (Exact match to User's 2nd Screenshot)
              Expanded(
                flex: 5,
                child: PopupMenuButton<String>(
                  offset: Offset(0, 38.h),
                  color: const Color(0xFF0F1A26),
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: const BorderSide(
                      color: Color(0xFF1B3B5C),
                      width: 1.0,
                    ),
                  ),
                  onSelected: viewModel.setSelectedSource,
                  itemBuilder: (context) {
                    return viewModel.sourceOptions.map((source) {
                      final isSelected = viewModel.selectedSource == source;
                      return PopupMenuItem<String>(
                        value: source,
                        height: 38.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                source,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? const Color(0xFF00B4FF)
                                      : Colors.white,
                                ),
                              ),
                            ),
                            if (isSelected) ...[
                              UIHelper.horizontalSpace(6.w),
                              Icon(
                                Icons.check_rounded,
                                color: const Color(0xFF00B4FF),
                                size: 16.sp,
                              ),
                            ],
                          ],
                        ),
                      );
                    }).toList();
                  },
                  child: Container(
                    height: 36.h,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF091420),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFF1B3855),
                        width: 1.r,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.filter_alt_outlined,
                          color: const Color(0xFF00B4FF),
                          size: 15.sp,
                        ),
                        UIHelper.horizontalSpace(6.w),
                        Expanded(
                          child: Text(
                            viewModel.selectedSource,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.95),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Colors.white70,
                          size: 16.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              UIHelper.horizontalSpace(8.w),

              // 2. VIP Tier Dropdown
              Expanded(
                flex: 5,
                child: PopupMenuButton<String>(
                  offset: Offset(0, 38.h),
                  color: const Color(0xFF0F1A26),
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: const BorderSide(
                      color: Color(0xFF1B3B5C),
                      width: 1.0,
                    ),
                  ),
                  onSelected: viewModel.setSelectedVipTier,
                  itemBuilder: (context) {
                    return viewModel.vipTierOptions.map((tier) {
                      final isSelected = viewModel.selectedVipTier == tier;
                      return PopupMenuItem<String>(
                        value: tier,
                        height: 38.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                tier,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? const Color(0xFF00B4FF)
                                      : Colors.white,
                                ),
                              ),
                            ),
                            if (isSelected) ...[
                              UIHelper.horizontalSpace(6.w),
                              Icon(
                                Icons.check_rounded,
                                color: const Color(0xFF00B4FF),
                                size: 16.sp,
                              ),
                            ],
                          ],
                        ),
                      );
                    }).toList();
                  },
                  child: Container(
                    height: 36.h,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF091420),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFF1B3855),
                        width: 1.r,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.workspace_premium_outlined,
                          color: const Color(0xFFFFB020),
                          size: 15.sp,
                        ),
                        UIHelper.horizontalSpace(6.w),
                        Expanded(
                          child: Text(
                            viewModel.selectedVipTier,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.95),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Colors.white70,
                          size: 16.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(10.h),

        // 3. Quick Source Filter Chips (1-tap access)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: viewModel.sourceOptions.map((source) {
              final isSelected = viewModel.selectedSource == source;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => viewModel.setSelectedSource(source),
                    borderRadius: BorderRadius.circular(20.r),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0C2B47)
                            : const Color(0xFF0A1522),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0091FF)
                              : const Color(0xFF172B40),
                          width: 1.r,
                        ),
                      ),
                      child: Text(
                        source,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected
                              ? const Color(0xFF00B4FF)
                              : Colors.white.withValues(alpha: 0.70),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
