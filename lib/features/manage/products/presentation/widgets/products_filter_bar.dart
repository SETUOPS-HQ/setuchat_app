import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/products_view_model.dart';

class ProductsFilterBar extends StatelessWidget {
  final ProductsViewModel viewModel;

  const ProductsFilterBar({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Search Bar
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            height: 42.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: const Color(0xFF091420),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF172B40),
                width: 1.r,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: Colors.white.withValues(alpha: 0.45),
                  size: 20.sp,
                ),
                UIHelper.horizontalSpace(8.w),
                Expanded(
                  child: TextField(
                    onChanged: viewModel.setSearchQuery,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search by title, SKU, or category...',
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

        // 2. Dropdowns Row: Categories | Sort | View Toggle
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // Category Dropdown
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
                  onSelected: viewModel.setCategory,
                  itemBuilder: (context) {
                    return viewModel.categoryOptions.map((cat) {
                      final isSelected = viewModel.selectedCategory == cat;
                      return PopupMenuItem<String>(
                        value: cat,
                        height: 38.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                cat,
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
                    height: 34.h,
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
                        Flexible(
                          child: Text(
                            viewModel.selectedCategory,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              color: Colors.white.withValues(alpha: 0.9),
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

              // Sort Dropdown
              Expanded(
                flex: 4,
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
                  onSelected: viewModel.setSort,
                  itemBuilder: (context) {
                    return viewModel.sortOptions.map((s) {
                      final isSelected = viewModel.selectedSort == s;
                      return PopupMenuItem<String>(
                        value: s,
                        height: 38.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                s,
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
                    height: 34.h,
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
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
                        Flexible(
                          child: Text(
                            viewModel.selectedSort,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              color: Colors.white.withValues(alpha: 0.9),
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

              // View Toggle (Grid ▦ vs List ☰)
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: viewModel.toggleViewMode,
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    height: 34.h,
                    width: 36.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF091420),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFF1B3855),
                        width: 1.r,
                      ),
                    ),
                    child: Icon(
                      viewModel.isGridView
                          ? Icons.view_list_rounded
                          : Icons.grid_view_rounded,
                      color: const Color(0xFF00B4FF),
                      size: 18.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(10.h),

        // 3. Status Filter Chips (All Items, In Stock, Low Stock, Out of Stock)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: viewModel.stockFilterTabs.map((tab) {
              final isSelected = viewModel.selectedStockFilter == tab;
              int count = 0;
              if (tab == 'All Items') count = viewModel.totalProductsCount;
              if (tab == 'In Stock') count = viewModel.inStockCount;
              if (tab == 'Low Stock (≤5)') count = viewModel.lowStockCount;
              if (tab == 'Out of Stock') count = viewModel.outOfStockCount;

              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => viewModel.setStockFilter(tab),
                    borderRadius: BorderRadius.circular(20.r),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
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
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            tab,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.sp,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? const Color(0xFF00B4FF)
                                  : Colors.white.withValues(alpha: 0.70),
                            ),
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF0091FF)
                                  : Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              '$count',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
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
