import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/models/ecommerce_models.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/view_models/ecommerce_integrations_view_model.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/connect_store_modal.dart';
import 'widgets/connected_store_card.dart';
import 'widgets/ecommerce_platform_card.dart';

class EcommerceIntegrationsScreen extends StatelessWidget {
  const EcommerceIntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<EcommerceIntegrationsViewModel>(
      create: (_) => locator.isRegistered<EcommerceIntegrationsViewModel>()
          ? locator<EcommerceIntegrationsViewModel>()
          : EcommerceIntegrationsViewModel(),
      child: const _EcommerceIntegrationsContent(),
    );
  }
}

class _EcommerceIntegrationsContent extends StatelessWidget {
  const _EcommerceIntegrationsContent();

  void _showDisconnectDialog(
    BuildContext context, {
    required String storeName,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0C1F33),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1E3A5F), width: 0.8),
        ),
        title: Text(
          'Disconnect Store',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to disconnect $storeName? Products and catalog sync for this store will be paused.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white70,
            height: 1.45,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white54,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF0C243B),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    side: const BorderSide(
                      color: Color(0xFFFF5252),
                      width: 0.8,
                    ),
                  ),
                  duration: const Duration(seconds: 2),
                  content: Text(
                    '$storeName disconnected successfully.',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5252),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
            ),
            child: Text(
              'Disconnect',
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
    );
  }

  void _openConnectModal(
    BuildContext context,
    EcommerceIntegrationsViewModel viewModel,
    EcommercePlatform platform,
  ) {
    ConnectStoreModal.show(
      context,
      platform: platform,
      onConnect: ({required String name, required String url}) {
        viewModel.addStore(name: name, platform: platform, storeUrl: url);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF0C243B),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
              side: const BorderSide(color: Color(0xFF00E5A3), width: 0.8),
            ),
            duration: const Duration(seconds: 2),
            content: Text(
              '$name connected and catalog sync initiated!',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<EcommerceIntegrationsViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top Header: Standard Back Button + Clean Left-aligned Title (No Subtitle)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 19.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: Text(
                      'E-commerce Integrations',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 40.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SECTION 1: CONNECT E-COMMERCE PLATFORM
                    _buildSectionHeader(
                      title: 'CONNECT E-COMMERCE PLATFORM',
                      subtitle:
                          'Sync your online shop products, inventory counts, and prices directly into SetuChat.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    // Platform 1: Shopify Store
                    EcommercePlatformCard(
                      platform: EcommercePlatform.shopify,
                      title: 'Shopify Store',
                      description:
                          'Connect via Shopify Admin API Access Token to import catalog and variant stock.',
                      buttonLabel: 'Connect Shopify',
                      brandColor: const Color(0xFF95BF47),
                      brandIcon: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Assets.images.shopify.image(
                          width: 32.r,
                          height: 32.r,
                          fit: BoxFit.contain,
                        ),
                      ),
                      onConnect: () => _openConnectModal(
                        context,
                        viewModel,
                        EcommercePlatform.shopify,
                      ),
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Platform 2: WooCommerce
                    EcommercePlatformCard(
                      platform: EcommercePlatform.woocommerce,
                      title: 'WooCommerce',
                      description:
                          'Connect WordPress / WooCommerce via REST API Consumer Key and Consumer Secret.',
                      buttonLabel: 'Connect WooCommerce',
                      brandColor: const Color(0xFFA855F7),
                      brandIcon: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Assets.images.wocommarce.image(
                          width: 32.r,
                          height: 32.r,
                          fit: BoxFit.contain,
                        ),
                      ),
                      onConnect: () => _openConnectModal(
                        context,
                        viewModel,
                        EcommercePlatform.woocommerce,
                      ),
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Platform 3: Daraz BD
                    EcommercePlatformCard(
                      platform: EcommercePlatform.daraz,
                      title: 'Daraz BD',
                      description:
                          'Sync your Daraz Seller Center catalog using Daraz Open Platform App credentials.',
                      buttonLabel: 'Connect Daraz',
                      brandColor: const Color(0xFFFF6A00),
                      brandIcon: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Assets.images.daraz.image(
                          width: 32.r,
                          height: 32.r,
                          fit: BoxFit.contain,
                        ),
                      ),
                      onConnect: () => _openConnectModal(
                        context,
                        viewModel,
                        EcommercePlatform.daraz,
                      ),
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Platform 4: Custom ERP / API
                    EcommercePlatformCard(
                      platform: EcommercePlatform.customApi,
                      title: 'Custom ERP / API',
                      description:
                          'Connect any in-house MySQL, Postgres, MongoDB, or ERP backend via REST webhook.',
                      buttonLabel: 'Connect Custom API',
                      brandColor: const Color(0xFF00C7F2),
                      brandIcon: Icon(
                        Icons.storage_rounded,
                        color: const Color(0xFF00C7F2),
                        size: 22.sp,
                      ),
                      onConnect: () => _openConnectModal(
                        context,
                        viewModel,
                        EcommercePlatform.customApi,
                      ),
                    ),

                    UIHelper.verticalSpace(28.h),

                    // SECTION 2: CONNECTED STORES
                    _buildSectionHeader(
                      title: 'CONNECTED STORES (${viewModel.storesCount})',
                      subtitle:
                          'Active online stores linked to your SetuChat catalog.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    if (viewModel.storesCount == 0) ...[
                      // Exact empty state container from web screenshot
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 40.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF081422),
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: const Color(0xFF14273E),
                            width: 0.8,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 50.r,
                              height: 50.r,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F2236),
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: const Color(0xFF1A3859),
                                  width: 0.8,
                                ),
                              ),
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                color: Colors.white38,
                                size: 24.sp,
                              ),
                            ),
                            UIHelper.verticalSpace(14.h),
                            Text(
                              'No stores connected yet',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14.5.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            UIHelper.verticalSpace(6.h),
                            Text(
                              'Connect your Shopify, WooCommerce, Daraz, or Custom ERP API above to sync your catalog.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withValues(alpha: 0.5),
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      ...viewModel.connectedStores.map((store) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: ConnectedStoreCard(
                            store: store,
                            isSyncing: viewModel.isStoreSyncing(store.id),
                            onSync: () => viewModel.syncStore(store.id),
                            onDisconnect: () {
                              _showDisconnectDialog(
                                context,
                                storeName: store.name,
                                onConfirm: () =>
                                    viewModel.disconnectStore(store.id),
                              );
                            },
                          ),
                        );
                      }),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: Colors.white.withValues(alpha: 0.6),
          ),
        ),
        UIHelper.verticalSpace(4.h),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.45),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
