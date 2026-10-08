import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/products_view_model.dart';

class ProductsMetricsRow extends StatelessWidget {
  final ProductsViewModel viewModel;

  const ProductsMetricsRow({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat('#,##0');

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          // Row 1: Total Products & In Stock (Same size containers)
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.totalProductsCount}',
                  label: 'Total Products',
                  icon: Icons.inventory_2_outlined,
                  iconColor: const Color(0xFF00B4FF),
                  iconBgColor: const Color(0xFF0A2238),
                  borderColor: const Color(0xFF133F66),
                  isSelected: viewModel.selectedStockFilter == 'All Items',
                  onTap: () {
                    viewModel.setStockFilter('All Items');
                  },
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.inStockCount}',
                  label: 'In Stock',
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: const Color(0xFF00E5A3),
                  iconBgColor: const Color(0xFF0A2E22),
                  borderColor: const Color(0xFF13543E),
                  isSelected: viewModel.selectedStockFilter == 'In Stock',
                  onTap: () {
                    if (viewModel.selectedStockFilter == 'In Stock') {
                      viewModel.setStockFilter('All Items');
                    } else {
                      viewModel.setStockFilter('In Stock');
                    }
                  },
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 2: Low Stock (≤5) & Out of Stock (Same size containers)
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.lowStockCount}',
                  label: 'Low Stock (≤5)',
                  icon: Icons.error_outline_rounded,
                  iconColor: const Color(0xFFFFB020),
                  iconBgColor: const Color(0xFF261D0C),
                  borderColor: const Color(0xFF3D2C10),
                  isSelected: viewModel.selectedStockFilter == 'Low Stock (≤5)',
                  onTap: () {
                    if (viewModel.selectedStockFilter == 'Low Stock (≤5)') {
                      viewModel.setStockFilter('All Items');
                    } else {
                      viewModel.setStockFilter('Low Stock (≤5)');
                    }
                  },
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.outOfStockCount}',
                  label: 'Out of Stock',
                  icon: Icons.cancel_outlined,
                  iconColor: const Color(0xFFFF5252),
                  iconBgColor: const Color(0xFF2C0F14),
                  borderColor: const Color(0xFF521921),
                  isSelected: viewModel.selectedStockFilter == 'Out of Stock',
                  onTap: () {
                    if (viewModel.selectedStockFilter == 'Out of Stock') {
                      viewModel.setStockFilter('All Items');
                    } else {
                      viewModel.setStockFilter('Out of Stock');
                    }
                  },
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 3: Catalog Value alone (100% full width)
          _buildMetricCard(
            count: '৳${currencyFormatter.format(viewModel.catalogValue)}',
            label: 'Catalog Value',
            icon: Icons.attach_money_rounded,
            iconColor: const Color(0xFFA855F7),
            iconBgColor: const Color(0xFF24143D),
            borderColor: const Color(0xFF42216E),
            isHighlighted: true,
            isFullWidth: true,
            onTap: () {
              viewModel.setStockFilter('All Items');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required String count,
    required String label,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required Color borderColor,
    bool isHighlighted = false,
    bool isSelected = false,
    bool isFullWidth = false,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          width: isFullWidth ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: isFullWidth ? 16.w : 12.w,
            vertical: 12.h,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF0A1522),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? iconColor : const Color(0xFF172B40),
              width: isSelected ? 1.5.r : 1.r,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: iconColor.withValues(alpha: 0.20),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 34.r,
                height: 34.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: borderColor,
                    width: 0.8.r,
                  ),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 18.sp,
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Label text on top
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    ),
                    UIHelper.verticalSpace(2.h),
                    // Value / Number underneath
                    Text(
                      count,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: isFullWidth ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w700,
                        color: isHighlighted
                            ? const Color(0xFFC084FC)
                            : Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
