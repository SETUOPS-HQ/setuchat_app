import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/customers_view_model.dart';
import 'add_customer_dialog.dart';

class CustomersHeader extends StatelessWidget {
  final CustomersViewModel viewModel;

  const CustomersHeader({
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
                'Customer contact directory exported to Excel sheet successfully.',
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
        // 1. Back button + Title & subtitle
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
                    Row(
                      children: [
                        Text(
                          'Customers',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFF132A42),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: const Color(0xFF1F4873),
                              width: 0.8.r,
                            ),
                          ),
                          child: Text(
                            '${viewModel.totalCustomersCount}',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF00B4FF),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Directory of synced contacts and customer history',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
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

        // 2. Action row: + Add Customer & Export to Excel
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // + Add Customer (Primary CTA)
              Expanded(
                flex: 12,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => AddCustomerDialog.show(context, viewModel),
                    borderRadius: BorderRadius.circular(9.r),
                    child: Container(
                      height: 38.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0091FF),
                        borderRadius: BorderRadius.circular(9.r),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFF0091FF).withValues(alpha: 0.30),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_add_alt_1_rounded,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Flexible(
                            child: Text(
                              'Add Customer',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.5.sp,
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
              ),

              UIHelper.horizontalSpace(8.w),

              // Export to Excel (Green button from Web)
              Expanded(
                flex: 11,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _onExportToExcel(context),
                    borderRadius: BorderRadius.circular(9.r),
                    child: Container(
                      height: 38.h,
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A221C),
                        borderRadius: BorderRadius.circular(9.r),
                        border: Border.all(
                          color: const Color(0xFF135842),
                          width: 1.r,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.table_chart_outlined,
                            color: const Color(0xFF00E5A3),
                            size: 15.sp,
                          ),
                          UIHelper.horizontalSpace(5.w),
                          Flexible(
                            child: Text(
                              'Export to Excel',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00E5A3),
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
