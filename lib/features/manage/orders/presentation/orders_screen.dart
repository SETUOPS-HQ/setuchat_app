import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/orders_view_model.dart';
import 'widgets/bulk_dispatch_sheet.dart';
import 'widgets/order_card.dart';
import 'widgets/orders_filter_bar.dart';
import 'widgets/orders_header.dart';
import 'widgets/orders_metrics_row.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OrdersViewModel>(
      create: (_) => locator.isRegistered<OrdersViewModel>()
          ? locator<OrdersViewModel>()
          : OrdersViewModel(),
      child: const _OrdersViewContent(),
    );
  }
}

class _OrdersViewContent extends StatelessWidget {
  const _OrdersViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OrdersViewModel>();
    final orders = viewModel.filteredOrders;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header (Back button, Title, Subtitle, Bulk Dispatch, Export, Courier Setup)
            OrdersHeader(viewModel: viewModel),

            UIHelper.verticalSpace(12.h),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 5 Metric Summary Cards (Pending, Confirmed, Shipped, Delivered, Revenue)
                    OrdersMetricsRow(viewModel: viewModel),

                    UIHelper.verticalSpace(14.h),

                    // Search Input & Filter Tabs
                    OrdersFilterBar(viewModel: viewModel),

                    UIHelper.verticalSpace(14.h),

                    // Select All Row
                    if (orders.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => viewModel
                                  .toggleSelectAll(!viewModel.isAllSelected),
                              behavior: HitTestBehavior.opaque,
                              child: Row(
                                children: [
                                  Container(
                                    width: 18.r,
                                    height: 18.r,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: viewModel.isAllSelected
                                          ? const Color(0xFF00B4FF)
                                          : const Color(0xFF0F263C),
                                      borderRadius: BorderRadius.circular(4.r),
                                      border: Border.all(
                                        color: viewModel.isAllSelected
                                            ? const Color(0xFF00B4FF)
                                            : const Color(0xFF234B70),
                                        width: 1.2.r,
                                      ),
                                    ),
                                    child: viewModel.isAllSelected
                                        ? Icon(
                                            Icons.check_rounded,
                                            size: 13.sp,
                                            color: Colors.white,
                                          )
                                        : null,
                                  ),
                                  UIHelper.horizontalSpace(8.w),
                                  Text(
                                    'Select All (${orders.length})',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          Colors.white.withValues(alpha: 0.70),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (viewModel.selectedCount > 0)
                              Text(
                                '${viewModel.selectedCount} selected',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.5.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00B4FF),
                                ),
                              ),
                          ],
                        ),
                      ),

                    UIHelper.verticalSpace(10.h),

                    // Order Cards List
                    if (orders.isEmpty)
                      _buildEmptyState()
                    else
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          children: orders
                              .map(
                                (order) => OrderCard(
                                  order: order,
                                  onToggleSelect: () =>
                                      viewModel.toggleOrderSelection(order.id),
                                  onStatusChanged: (newStatus) =>
                                      viewModel.updateOrderStatus(
                                          order.id, newStatus),
                                  onDelete: () =>
                                      viewModel.deleteOrder(order.id),
                                ),
                              )
                              .toList(),
                        ),
                      ),

                    UIHelper.verticalSpace(
                        viewModel.selectedCount > 0 ? 80.h : 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Floating Bulk Action Bar when items are selected
      bottomSheet: viewModel.selectedCount > 0
          ? Container(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),
              decoration: BoxDecoration(
                color: const Color(0xFF0F1B2B),
                border: Border(
                  top: BorderSide(
                    color: const Color(0xFF1E3A5A),
                    width: 1.r,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text(
                    '${viewModel.selectedCount} selected',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  // Bulk Dispatch
                  ElevatedButton.icon(
                    onPressed: () {
                      BulkDispatchSheet.show(
                        context,
                        onCourierSelected: (courier) {
                          viewModel.clearSelection();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: const Color(0xFF0C243B),
                              content: Text('Dispatched via $courier'),
                            ),
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.local_shipping_outlined, size: 15.sp),
                    label: Text(
                      'Dispatch',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0091FF),
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(8.w),
                  // Delete Selected
                  OutlinedButton.icon(
                    onPressed: viewModel.deleteSelectedOrders,
                    icon: Icon(Icons.delete_outline_rounded,
                        color: const Color(0xFFFF5252), size: 15.sp),
                    label: Text(
                      'Delete',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFFF5252),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF6B1D22)),
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 24.w),
      alignment: Alignment.center,
      child: Column(
        children: [
          Container(
            width: 56.r,
            height: 56.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF0E2235),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF1B4368),
                width: 1.r,
              ),
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              color: const Color(0xFF00B4FF),
              size: 26.sp,
            ),
          ),
          UIHelper.verticalSpace(14.h),
          Text(
            'No orders found',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'No matching orders found for this search or filter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }
}
