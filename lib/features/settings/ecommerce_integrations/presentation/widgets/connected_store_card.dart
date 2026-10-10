import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/ecommerce_models.dart';

class ConnectedStoreCard extends StatelessWidget {
  final ConnectedStore store;
  final bool isSyncing;
  final VoidCallback onSync;
  final VoidCallback onDisconnect;

  const ConnectedStoreCard({
    super.key,
    required this.store,
    required this.isSyncing,
    required this.onSync,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: const Color(0xFF14273E), width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Store Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: _getPlatformColor(
                    store.platform,
                  ).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: _getPlatformColor(
                      store.platform,
                    ).withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                alignment: Alignment.center,
                child: _buildStoreLogo(store.platform),
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      store.name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    UIHelper.verticalSpace(4.h),
                    Wrap(
                      spacing: 6.w,
                      runSpacing: 4.h,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF132338),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            _getPlatformName(store.platform),
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        if (store.isActive)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF00E5A3,
                              ).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(
                                color: const Color(
                                  0xFF00E5A3,
                                ).withValues(alpha: 0.3),
                                width: 0.8,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 5.r,
                                  height: 5.r,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00E5A3),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                UIHelper.horizontalSpace(4.w),
                                Text(
                                  'Active & Synced',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10.5.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF00E5A3),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // URL & Catalog count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  store.storeUrl,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF05111E),
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: const Color(0xFF14273E),
                    width: 0.6,
                  ),
                ),
                child: Text(
                  '${store.productsCount} products',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF00C7F2),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.6),
            height: 1,
            thickness: 0.8,
          ),

          UIHelper.verticalSpace(10.h),

          // Controls Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Synced: ${store.lastSyncedAt}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: Colors.white.withValues(alpha: 0.45),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Row(
                children: [
                  // Sync Button
                  InkWell(
                    onTap: isSyncing ? null : onSync,
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1D2E),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: const Color(0xFF18324E),
                          width: 0.8,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isSyncing)
                            SizedBox(
                              width: 12.r,
                              height: 12.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 1.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF00C7F2),
                                ),
                              ),
                            )
                          else
                            Icon(
                              Icons.sync_rounded,
                              color: const Color(0xFF00C7F2),
                              size: 14.sp,
                            ),
                          UIHelper.horizontalSpace(5.w),
                          Text(
                            isSyncing ? 'Syncing...' : 'Sync Now',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF00C7F2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.horizontalSpace(8.w),

                  // Disconnect Button
                  InkWell(
                    onTap: onDisconnect,
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      padding: EdgeInsets.all(7.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF5252).withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: const Color(
                            0xFFFF5252,
                          ).withValues(alpha: 0.25),
                          width: 0.8,
                        ),
                      ),
                      child: Icon(
                        Icons.delete_outline_rounded,
                        color: const Color(0xFFFF5252),
                        size: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getPlatformName(EcommercePlatform platform) {
    switch (platform) {
      case EcommercePlatform.shopify:
        return 'Shopify';
      case EcommercePlatform.woocommerce:
        return 'WooCommerce';
      case EcommercePlatform.daraz:
        return 'Daraz BD';
      case EcommercePlatform.customApi:
        return 'Custom ERP';
    }
  }

  Color _getPlatformColor(EcommercePlatform platform) {
    switch (platform) {
      case EcommercePlatform.shopify:
        return const Color(0xFF95BF47);
      case EcommercePlatform.woocommerce:
        return const Color(0xFF96588A);
      case EcommercePlatform.daraz:
        return const Color(0xFFFF6A00);
      case EcommercePlatform.customApi:
        return const Color(0xFF00C7F2);
    }
  }

  Widget _buildStoreLogo(EcommercePlatform platform) {
    switch (platform) {
      case EcommercePlatform.shopify:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.shopify.image(
            width: 26.r,
            height: 26.r,
            fit: BoxFit.contain,
          ),
        );
      case EcommercePlatform.woocommerce:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.wocommarce.image(
            width: 26.r,
            height: 26.r,
            fit: BoxFit.contain,
          ),
        );
      case EcommercePlatform.daraz:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.daraz.image(
            width: 26.r,
            height: 26.r,
            fit: BoxFit.contain,
          ),
        );
      case EcommercePlatform.customApi:
        return Icon(
          Icons.storage_rounded,
          color: const Color(0xFF00C7F2),
          size: 20.sp,
        );
    }
  }
}
