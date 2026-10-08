import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/orders_view_model.dart';
import 'courier_setup_dialog.dart';

class OrdersHeader extends StatelessWidget {
  final OrdersViewModel viewModel;

  const OrdersHeader({
    super.key,
    required this.viewModel,
  });

  void _onExportToExcel(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFF00E5A3).withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.table_chart_rounded,
                color: const Color(0xFF00E5A3), size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Order records exported to Excel sheet successfully.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleCourierSelected(BuildContext context, String courierName) {
    viewModel.clearSelection();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFF00B4FF).withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.local_shipping_rounded,
                color: const Color(0xFF00B4FF), size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Dispatched orders via $courierName.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Top App Bar Row: Back Button + Title & Count
        Padding(
          padding: EdgeInsets.fromLTRB(12.w, 6.h, 16.w, 4.h),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20.sp,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Orders',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Text(
                      '${viewModel.allOrders.length} customer orders recorded',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.60),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(12.h),

        // 2. Action Buttons in a Single Non-scrollable Row (Dispatch, Export to Excel, Courier)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // 1. Dispatch (Blue pill button with dropdown menu)
              Expanded(
                flex: 11,
                child: PopupMenuButton<String>(
                  offset: Offset(0, 42.h),
                  color: const Color(0xFF0F1A26),
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: const BorderSide(
                      color: Color(0xFF1B3B5C),
                      width: 1.0,
                    ),
                  ),
                  onSelected: (String courierName) {
                    _handleCourierSelected(context, courierName);
                  },
                  itemBuilder: (BuildContext context) {
                    return [
                      PopupMenuItem<String>(
                        enabled: false,
                        height: 30.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Text(
                          'SELECT COURIER:',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.50),
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Default Courier',
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Default Courier',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            UIHelper.horizontalSpace(8.w),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                'Auto',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white.withValues(alpha: 0.50),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Steadfast Courier',
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.r,
                              height: 8.r,
                              decoration: const BoxDecoration(
                                color: Color(0xFF00C7E5),
                                shape: BoxShape.circle,
                              ),
                            ),
                            UIHelper.horizontalSpace(8.w),
                            Expanded(
                              child: Text(
                                'Steadfast Courier',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF00C7E5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Pathao Courier',
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.r,
                              height: 8.r,
                              decoration: const BoxDecoration(
                                color: Color(0xFFFF5252),
                                shape: BoxShape.circle,
                              ),
                            ),
                            UIHelper.horizontalSpace(8.w),
                            Expanded(
                              child: Text(
                                'Pathao Courier',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFFF5252),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'RedX Courier',
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.r,
                              height: 8.r,
                              decoration: const BoxDecoration(
                                color: Color(0xFFFF5252),
                                shape: BoxShape.circle,
                              ),
                            ),
                            UIHelper.horizontalSpace(8.w),
                            Expanded(
                              child: Text(
                                'RedX Courier',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFFF5252),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
                  child: Container(
                    height: 38.h,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0091FF),
                      borderRadius: BorderRadius.circular(9.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0091FF).withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.local_shipping_outlined,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                        UIHelper.horizontalSpace(4.w),
                        Flexible(
                          child: Text(
                            'Dispatch',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(2.w),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Colors.white,
                          size: 15.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              UIHelper.horizontalSpace(6.w),

              // 2. Export to Excel (Green accent)
              Expanded(
                flex: 14,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _onExportToExcel(context),
                    borderRadius: BorderRadius.circular(9.r),
                    child: Container(
                      height: 38.h,
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C1927),
                        borderRadius: BorderRadius.circular(9.r),
                        border: Border.all(
                          color: const Color(0xFF1B3855),
                          width: 1.r,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.table_chart_outlined,
                            color: const Color(0xFF00E5A3),
                            size: 14.sp,
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Flexible(
                            child: Text(
                              'Export to Excel',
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
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              UIHelper.horizontalSpace(6.w),

              // 3. Courier (Cyan accent)
              Expanded(
                flex: 10,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => CourierSetupDialog.show(context),
                    borderRadius: BorderRadius.circular(9.r),
                    child: Container(
                      height: 38.h,
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C1927),
                        borderRadius: BorderRadius.circular(9.r),
                        border: Border.all(
                          color: const Color(0xFF1B3855),
                          width: 1.r,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.local_shipping_outlined,
                            color: const Color(0xFF00B4FF),
                            size: 14.sp,
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Flexible(
                            child: Text(
                              'Courier',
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
                        ],
                      ),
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
