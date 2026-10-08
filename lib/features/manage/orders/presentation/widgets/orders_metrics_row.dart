import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/orders_view_model.dart';

class OrdersMetricsRow extends StatelessWidget {
  final OrdersViewModel viewModel;

  const OrdersMetricsRow({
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
          // Row 1: Pending & Confirmed (Same size containers)
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.pendingCount}',
                  label: 'Pending',
                  icon: Icons.access_time_rounded,
                  iconColor: const Color(0xFFFFB020),
                  iconBgColor: const Color(0xFF261D0C),
                  borderColor: const Color(0xFF3D2C10),
                  isSelected: viewModel.selectedFilter == 'Pending',
                  onTap: () {
                    if (viewModel.selectedFilter == 'Pending') {
                      viewModel.setFilter('All Orders');
                    } else {
                      viewModel.setFilter('Pending');
                    }
                  },
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.confirmedCount}',
                  label: 'Confirmed',
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: const Color(0xFF00B4FF),
                  iconBgColor: const Color(0xFF0A2238),
                  borderColor: const Color(0xFF133F66),
                  isSelected: viewModel.selectedFilter == 'Confirmed',
                  onTap: () {
                    if (viewModel.selectedFilter == 'Confirmed') {
                      viewModel.setFilter('All Orders');
                    } else {
                      viewModel.setFilter('Confirmed');
                    }
                  },
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 2: Shipped & Delivered (Same size containers)
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.shippedCount}',
                  label: 'Shipped',
                  icon: Icons.local_shipping_outlined,
                  iconColor: const Color(0xFFA855F7),
                  iconBgColor: const Color(0xFF24143D),
                  borderColor: const Color(0xFF42216E),
                  isSelected: viewModel.selectedFilter == 'Shipped',
                  onTap: () {
                    if (viewModel.selectedFilter == 'Shipped') {
                      viewModel.setFilter('All Orders');
                    } else {
                      viewModel.setFilter('Shipped');
                    }
                  },
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: _buildMetricCard(
                  count: '${viewModel.deliveredCount}',
                  label: 'Delivered',
                  icon: Icons.inventory_2_outlined,
                  iconColor: const Color(0xFF00E5A3),
                  iconBgColor: const Color(0xFF0A2E22),
                  borderColor: const Color(0xFF13543E),
                  isSelected: viewModel.selectedFilter == 'Delivered',
                  onTap: () {
                    if (viewModel.selectedFilter == 'Delivered') {
                      viewModel.setFilter('All Orders');
                    } else {
                      viewModel.setFilter('Delivered');
                    }
                  },
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 3: Revenue alone (100% full width)
          _buildMetricCard(
            count: '৳${currencyFormatter.format(viewModel.totalRevenue)}',
            label: 'Revenue',
            icon: Icons.shopping_bag_outlined,
            iconColor: const Color(0xFF00E5A3),
            iconBgColor: const Color(0xFF092923),
            borderColor: const Color(0xFF125446),
            isHighlighted: true,
            isFullWidth: true,
            onTap: () {
              viewModel.setFilter('All Orders');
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
                    // Label text on top beside icon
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
                    // Value / Number underneath the label
                    Text(
                      count,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: isFullWidth ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w700,
                        color: isHighlighted
                            ? const Color(0xFF00E5A3)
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
