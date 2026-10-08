import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';

class ConnectStoreDialog extends StatelessWidget {
  const ConnectStoreDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (_) => const ConnectStoreDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 20.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1A26),
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: const Color(0xFF1E354F),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 32.r,
                        height: 32.r,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5A3).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          Icons.storefront_outlined,
                          color: const Color(0xFF00E5A3),
                          size: 18.sp,
                        ),
                      ),
                      UIHelper.horizontalSpace(10.w),
                      Expanded(
                        child: Text(
                          'Connect Store',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    Icons.close_rounded,
                    color: Colors.white.withValues(alpha: 0.6),
                    size: 20.sp,
                  ),
                  constraints: const BoxConstraints(),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            UIHelper.verticalSpace(14.h),
            Text(
              'Sync your product catalog, real-time inventory and pricing with your online storefront.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.65),
                height: 1.4,
              ),
            ),
            UIHelper.verticalSpace(16.h),

            // Store items
            _buildStoreItem(
              title: 'Shopify Store',
              status: 'Ready to connect',
              isConnected: false,
              icon: Icons.shopping_bag_outlined,
              iconColor: const Color(0xFF95BF47),
              onTap: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Shopify integration initiated')),
                );
              },
            ),
            UIHelper.verticalSpace(10.h),
            _buildStoreItem(
              title: 'WooCommerce',
              status: 'Ready to connect',
              isConnected: false,
              icon: Icons.store_mall_directory_outlined,
              iconColor: const Color(0xFF96588A),
              onTap: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('WooCommerce integration initiated')),
                );
              },
            ),
            UIHelper.verticalSpace(10.h),
            _buildStoreItem(
              title: 'Custom API / Webhook',
              status: 'Connected',
              isConnected: true,
              icon: Icons.code_rounded,
              iconColor: const Color(0xFF00B4FF),
              onTap: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Custom API settings opened')),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildStoreItem({
    required String title,
    required String status,
    required bool isConnected,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFF142435),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: const Color(0xFF1E3A56),
              width: 1.r,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32.r,
                height: 32.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, color: iconColor, size: 18.sp),
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      status,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: isConnected
                            ? const Color(0xFF00E5A3)
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: isConnected
                      ? const Color(0xFF00E5A3).withValues(alpha: 0.15)
                      : const Color(0xFF0091FF).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  isConnected ? 'Configured' : 'Connect',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: isConnected
                        ? const Color(0xFF00E5A3)
                        : const Color(0xFF00B4FF),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
