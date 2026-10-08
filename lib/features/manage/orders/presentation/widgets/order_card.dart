import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/order_model.dart';
import 'delete_order_dialog.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onToggleSelect;
  final Function(OrderStatus newStatus) onStatusChanged;
  final VoidCallback onDelete;

  const OrderCard({
    super.key,
    required this.order,
    required this.onToggleSelect,
    required this.onStatusChanged,
    required this.onDelete,
  });

  void _showStatusMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 24.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1722),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          border: Border.all(
            color: const Color(0xFF1E2F44),
            width: 1.r,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            UIHelper.verticalSpace(14.h),
            Text(
              'UPDATE ORDER STATUS:',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
            UIHelper.verticalSpace(10.h),
            ...OrderStatus.values.map(
              (status) {
                final isSelected = order.status == status;
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8.r),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      onStatusChanged(status);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 4.w,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 10.r,
                            height: 10.r,
                            decoration: BoxDecoration(
                              color: _getStatusColor(status),
                              shape: BoxShape.circle,
                            ),
                          ),
                          UIHelper.horizontalSpace(12.w),
                          Expanded(
                            child: Text(
                              status.label,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14.sp,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected
                                    ? _getStatusColor(status)
                                    : Colors.white,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_rounded,
                              color: _getStatusColor(status),
                              size: 18.sp,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return const Color(0xFFFFB020);
      case OrderStatus.confirmed:
        return const Color(0xFF00B4FF);
      case OrderStatus.shipped:
        return const Color(0xFFA855F7);
      case OrderStatus.delivered:
        return const Color(0xFF00E5A3);
      case OrderStatus.cancelled:
        return const Color(0xFFFF5252);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat('#,##0');
    final statusColor = _getStatusColor(order.status);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF091624),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: order.isSelected
              ? const Color(0xFF00B4FF)
              : const Color(0xFF142C44),
          width: order.isSelected ? 1.5.r : 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header: Checkbox + Order Code + Type Badge + Date
            Row(
              children: [
                GestureDetector(
                  onTap: onToggleSelect,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 20.r,
                    height: 20.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: order.isSelected
                          ? const Color(0xFF00B4FF)
                          : const Color(0xFF0F263C),
                      borderRadius: BorderRadius.circular(4.r),
                      border: Border.all(
                        color: order.isSelected
                            ? const Color(0xFF00B4FF)
                            : const Color(0xFF234B70),
                        width: 1.2.r,
                      ),
                    ),
                    child: order.isSelected
                        ? Icon(
                            Icons.check_rounded,
                            size: 14.sp,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),

                // Calendar icon + Order code + Type Badge
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        color: const Color(0xFF00B4FF),
                        size: 14.sp,
                      ),
                      UIHelper.horizontalSpace(6.w),
                      Flexible(
                        child: Text(
                          order.orderCode,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A2946),
                          borderRadius: BorderRadius.circular(4.r),
                          border: Border.all(
                            color: const Color(0xFF114D84),
                            width: 0.8.r,
                          ),
                        ),
                        child: Text(
                          order.orderType,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF00B4FF),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                UIHelper.horizontalSpace(8.w),

                // Date
                Text(
                  order.date,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.50),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(10.h),
            Divider(
              color: const Color(0xFF142C44).withValues(alpha: 0.6),
              height: 1,
              thickness: 1,
            ),
            UIHelper.verticalSpace(10.h),

            // 2. Customer Name & Phone
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 28.r,
                        height: 28.r,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF11253A),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF1F4368),
                            width: 1.r,
                          ),
                        ),
                        child: Icon(
                          Icons.person_rounded,
                          color: const Color(0xFF00B4FF),
                          size: 15.sp,
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.customerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              order.phone,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                UIHelper.horizontalSpace(8.w),

                // Total Amount
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'TOTAL',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.45),
                      ),
                    ),
                    Text(
                      '৳${currencyFormatter.format(order.totalAmount)}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            UIHelper.verticalSpace(8.h),

            // 3. Item Description
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: const Color(0xFF0F1E2E),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: 14.sp,
                  ),
                  UIHelper.horizontalSpace(6.w),
                  Expanded(
                    child: Text(
                      order.items,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(8.h),

            // 4. Courier Dispatch Slot
            Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  color: const Color(0xFF00B4FF),
                  size: 13.sp,
                ),
                UIHelper.horizontalSpace(6.w),
                Expanded(
                  child: Text(
                    order.courierSlot,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.60),
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(10.h),
            Divider(
              color: const Color(0xFF142C44).withValues(alpha: 0.6),
              height: 1,
              thickness: 1,
            ),
            UIHelper.verticalSpace(10.h),

            // 5. Actions Footer: Status Chip + Delete Action Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Status Chip (Tap to change)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _showStatusMenu(context),
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: statusColor.withValues(alpha: 0.40),
                          width: 1.r,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            color: statusColor,
                            size: 13.sp,
                          ),
                          UIHelper.horizontalSpace(5.w),
                          Text(
                            order.status.label,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                          UIHelper.horizontalSpace(3.w),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: statusColor,
                            size: 14.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Delete Action Button (Requested by user: "Actions e Akta delete button hbe.")
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      DeleteOrderDialog.show(
                        context,
                        orderCode: order.orderCode,
                        onConfirm: onDelete,
                      );
                    },
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF261014),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: const Color(0xFF5A1E26),
                          width: 0.8.r,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            color: const Color(0xFFFF5252),
                            size: 14.sp,
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Text(
                            'Delete',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFFFF5252),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
