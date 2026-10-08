import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/orders_view_model.dart';

class OrdersFilterBar extends StatelessWidget {
  final OrdersViewModel viewModel;

  const OrdersFilterBar({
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
                      hintText: 'Search orders by code, customer, phone...',
                      hintStyle: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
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
                      Icons.cancel_rounded,
                      color: Colors.white.withValues(alpha: 0.5),
                      size: 18.sp,
                    ),
                  ),
              ],
            ),
          ),
        ),

        UIHelper.verticalSpace(12.h),

        // 2. Filter Tabs Carousel
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: viewModel.filterTabs.map((tab) {
              final isSelected = viewModel.selectedFilter == tab;
              String label = tab;
              if (tab == 'Delivered' && viewModel.deliveredCount > 0) {
                label = 'Delivered ${viewModel.deliveredCount}';
              }

              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => viewModel.setFilter(tab),
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0F3255)
                            : const Color(0xFF0A1522),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF00B4FF)
                              : const Color(0xFF172B40),
                          width: 1.r,
                        ),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? const Color(0xFF00B4FF)
                              : Colors.white.withValues(alpha: 0.65),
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
