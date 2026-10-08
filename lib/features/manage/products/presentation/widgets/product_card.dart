import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final bool isGridView;
  final VoidCallback onToggleStatus;
  final VoidCallback onDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.isGridView,
    required this.onToggleStatus,
    required this.onDelete,
  });

  void _showProductOptions(BuildContext context) {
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
              'PRODUCT ACTIONS',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
            UIHelper.verticalSpace(10.h),
            _buildOptionRow(
              ctx: ctx,
              icon: product.publishStatus == ProductPublishStatus.active
                  ? Icons.pause_circle_outline_rounded
                  : Icons.play_circle_outline_rounded,
              iconColor: const Color(0xFF00B4FF),
              title: product.publishStatus == ProductPublishStatus.active
                  ? 'Pause Product (Hide from storefront)'
                  : 'Activate Product (Show in storefront)',
              onTap: () {
                Navigator.of(ctx).pop();
                onToggleStatus();
              },
            ),
            _buildOptionRow(
              ctx: ctx,
              icon: Icons.delete_outline_rounded,
              iconColor: const Color(0xFFFF5252),
              title: 'Delete Product',
              onTap: () {
                Navigator.of(ctx).pop();
                onDelete();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionRow({
    required BuildContext ctx,
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 20.sp),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.5.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat('#,##0');

    if (isGridView) {
      return _buildGridCard(context, currencyFormatter);
    }
    return _buildListCard(context, currencyFormatter);
  }

  // 1. Grid Card Layout (Vertical Card inspired by Web)
  Widget _buildGridCard(BuildContext context, NumberFormat currencyFormatter) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A1522),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF172B40),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image / Thumbnail area with badges
          Container(
            height: 125.h,
            decoration: BoxDecoration(
              color: const Color(0xFF061019),
              borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
            ),
            child: Stack(
              children: [
                // Centered Image icon
                Center(
                  child: Icon(
                    Icons.image_outlined,
                    color: Colors.white.withValues(alpha: 0.15),
                    size: 46.sp,
                  ),
                ),
                // Top Category badge
                Positioned(
                  top: 8.h,
                  left: 8.w,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                        width: 0.8.r,
                      ),
                    ),
                    child: Text(
                      product.category,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                // Duration / Spec badge
                if (product.duration != null)
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C243B).withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: const Color(0xFF00B4FF).withValues(alpha: 0.4),
                          width: 0.8.r,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            color: const Color(0xFF00B4FF),
                            size: 11.sp,
                          ),
                          UIHelper.horizontalSpace(3.w),
                          Text(
                            product.duration!,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9.5.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF00B4FF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Content area
          Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(2.h),

                // SKU
                Text(
                  'SKU: ${product.sku}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.45),
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                // Price and Status Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '৳${currencyFormatter.format(product.price)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14.5.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF00B4FF),
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(4.w),
                    _buildPublishBadge(product.publishStatus),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 2. List Card Layout (Wide Mobile-Optimized Card)
  Widget _buildListCard(BuildContext context, NumberFormat currencyFormatter) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1522),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF172B40),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Badges + Options menu
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8.w,
                  runSpacing: 4.h,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF071422),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                          width: 0.8.r,
                        ),
                      ),
                      child: Text(
                        product.category,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (product.duration != null)
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0C243B),
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(
                            color: const Color(0xFF00B4FF).withValues(alpha: 0.4),
                            width: 0.8.r,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              color: const Color(0xFF00B4FF),
                              size: 11.5.sp,
                            ),
                            UIHelper.horizontalSpace(4.w),
                            Text(
                              product.duration!,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00B4FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              UIHelper.horizontalSpace(6.w),
              IconButton(
                onPressed: () => _showProductOptions(context),
                icon: Icon(
                  Icons.more_horiz_rounded,
                  color: Colors.white.withValues(alpha: 0.6),
                  size: 20.sp,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Main body row: Image placeholder + Details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product thumbnail placeholder
              Container(
                width: 60.r,
                height: 60.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF07131F),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: const Color(0xFF16293C),
                    width: 1.r,
                  ),
                ),
                child: Icon(
                  Icons.image_outlined,
                  color: Colors.white.withValues(alpha: 0.2),
                  size: 28.sp,
                ),
              ),
              UIHelper.horizontalSpace(12.w),

              // Title, SKU & Price
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(2.h),
                    Text(
                      'SKU: ${product.sku}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.50),
                      ),
                    ),
                    UIHelper.verticalSpace(6.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '৳${currencyFormatter.format(product.price)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF00B4FF),
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(6.w),
                        _buildPublishBadge(product.publishStatus),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPublishBadge(ProductPublishStatus status) {
    Color dotColor;
    String label;

    switch (status) {
      case ProductPublishStatus.active:
        dotColor = const Color(0xFF00E5A3);
        label = 'Active';
        break;
      case ProductPublishStatus.paused:
        dotColor = const Color(0xFFFFB020);
        label = 'Paused';
        break;
      case ProductPublishStatus.draft:
        dotColor = Colors.white54;
        label = 'Draft';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: const Color(0xFF071422),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: const Color(0xFF1E354F),
          width: 0.8.r,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          UIHelper.horizontalSpace(5.w),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
