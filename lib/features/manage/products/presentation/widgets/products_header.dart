import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/products_view_model.dart';
import 'add_product_dialog.dart';
import 'connect_store_dialog.dart';

class ProductsHeader extends StatelessWidget {
  final ProductsViewModel viewModel;

  const ProductsHeader({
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
                'Product catalog exported to Excel sheet successfully.',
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

  void _onImport(BuildContext context) {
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
            Icon(Icons.file_upload_outlined,
                color: const Color(0xFF00B4FF), size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Bulk CSV/Excel catalog import ready.',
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
        // 1. Back button + Title & count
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
                      'Products',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Text(
                      '${viewModel.allProducts.length} items in your catalog',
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

        // 2. Action Buttons (Non-scrollable, all visible at once)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              // Primary CTA: + Add Product (Full width, vibrant blue glow)
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => AddProductDialog.show(context, viewModel),
                  borderRadius: BorderRadius.circular(10.r),
                  child: Container(
                    height: 42.h,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0091FF),
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0091FF).withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        UIHelper.horizontalSpace(6.w),
                        Text(
                          'Add Product',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              UIHelper.verticalSpace(8.h),

              // Companion Actions Row: Import | Export to Excel | Connect Store
              Row(
                children: [
                  // 1. Import
                  Expanded(
                    flex: 8,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _onImport(context),
                        borderRadius: BorderRadius.circular(9.r),
                        child: Container(
                          height: 36.h,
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
                                Icons.file_upload_outlined,
                                color: Colors.white.withValues(alpha: 0.8),
                                size: 14.sp,
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Flexible(
                                child: Text(
                                  'Import',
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

                  // 2. Export to Excel
                  Expanded(
                    flex: 12,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _onExportToExcel(context),
                        borderRadius: BorderRadius.circular(9.r),
                        child: Container(
                          height: 36.h,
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

                  // 3. Connect Store
                  Expanded(
                    flex: 11,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => ConnectStoreDialog.show(context),
                        borderRadius: BorderRadius.circular(9.r),
                        child: Container(
                          height: 36.h,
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
                                Icons.storefront_outlined,
                                color: const Color(0xFF00E5A3),
                                size: 14.sp,
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Flexible(
                                child: Text(
                                  'Connect Store',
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
            ],
          ),
        ),
      ],
    );
  }
}
