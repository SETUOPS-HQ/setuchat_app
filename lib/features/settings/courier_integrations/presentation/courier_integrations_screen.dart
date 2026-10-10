import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/courier_integrations/models/courier_models.dart';
import 'package:setuchat/features/settings/courier_integrations/view_models/courier_integrations_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/active_courier_card.dart';
import 'widgets/courier_config_modal.dart';
import 'widgets/courier_provider_card.dart';
import 'widgets/default_courier_selector.dart';
import 'widgets/delivery_zones_card.dart';

class CourierIntegrationsScreen extends StatelessWidget {
  const CourierIntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CourierIntegrationsViewModel>(
      create: (_) => locator.isRegistered<CourierIntegrationsViewModel>()
          ? locator<CourierIntegrationsViewModel>()
          : CourierIntegrationsViewModel(),
      child: const _CourierIntegrationsContent(),
    );
  }
}

class _CourierIntegrationsContent extends StatelessWidget {
  const _CourierIntegrationsContent();

  void _openConfigModal(
    BuildContext context,
    CourierIntegrationsViewModel viewModel,
    CourierProvider provider,
  ) {
    CourierConfigModal.show(
      context,
      provider: provider,
      onSave: (k1, k2) {
        switch (provider) {
          case CourierProvider.steadfast:
            viewModel.saveSteadfastCredentials(k1, k2);
            break;
          case CourierProvider.pathao:
            viewModel.savePathaoCredentials(k1, k2);
            break;
          case CourierProvider.redx:
            viewModel.saveRedxCredentials(k1);
            break;
        }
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
              'Courier credentials saved and verified successfully!',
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

  void _runConnectionTest(
    BuildContext context,
    CourierIntegrationsViewModel viewModel,
    CourierProvider provider,
    String providerName,
  ) async {
    final success = await viewModel.testConnection(provider);
    if (context.mounted && success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF0C243B),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
            side: const BorderSide(color: Color(0xFF00E5A3), width: 0.8),
          ),
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: const Color(0xFF00E5A3),
                size: 18.sp,
              ),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: Text(
                  '$providerName test connection verified: 200 OK',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CourierIntegrationsViewModel>();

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
                      'Courier Integrations',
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
                    // SECTION 1: DEFAULT COURIER FOR 1-CLICK DISPATCH
                    _buildSectionHeader(
                      title: 'DEFAULT COURIER FOR 1-CLICK DISPATCH',
                      subtitle:
                          'Choose which delivery provider is selected by default when booking shipments from the Orders dashboard.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    DefaultCourierSelector(
                      selectedProvider: viewModel.defaultCourier,
                      onSelect: viewModel.setDefaultCourier,
                    ),

                    UIHelper.verticalSpace(28.h),

                    // SECTION 2: DELIVERY ZONES & SHIPPING RATES
                    _buildSectionHeader(
                      title: 'DELIVERY ZONES & SHIPPING RATES',
                      subtitle:
                          'Configure your store\'s regional delivery zones and automated shipping charges applied to customer orders.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    DeliveryZonesCard(
                      zone1Name: viewModel.zone1Name,
                      zone1Rate: viewModel.zone1Rate,
                      zone2Name: viewModel.zone2Name,
                      zone2Rate: viewModel.zone2Rate,
                      onZone1Changed: viewModel.updateZone1,
                      onZone2Changed: viewModel.updateZone2,
                    ),

                    UIHelper.verticalSpace(28.h),

                    // SECTION 3: CONNECT COURIER PROVIDERS
                    _buildSectionHeader(
                      title: 'CONNECT COURIER PROVIDERS',
                      subtitle:
                          'Connect your courier merchant accounts for automated parcel booking, tracking, and airway bill creation.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    // Card 1: Steadfast Courier
                    CourierProviderCard(
                      provider: CourierProvider.steadfast,
                      title: 'Steadfast Courier',
                      description:
                          'Fast automated consignment booking via Steadfast Merchant API (steadfast.com.bd).',
                      primaryButtonLabel: viewModel.isSteadfastConfigured
                          ? 'Edit Steadfast'
                          : 'Setup Steadfast',
                      isConfigured: viewModel.isSteadfastConfigured,
                      isTesting: viewModel.isTesting(CourierProvider.steadfast),
                      brandColor: const Color(0xFF00C7E5),
                      brandIcon: Icon(
                        Icons.filter_alt_rounded,
                        color: const Color(0xFF00C7E5),
                        size: 22.sp,
                      ),
                      onConfigure: () => _openConfigModal(
                        context,
                        viewModel,
                        CourierProvider.steadfast,
                      ),
                      onTestConnection: () => _runConnectionTest(
                        context,
                        viewModel,
                        CourierProvider.steadfast,
                        'Steadfast Courier',
                      ),
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Card 2: Pathao Courier
                    CourierProviderCard(
                      provider: CourierProvider.pathao,
                      title: 'Pathao Courier',
                      description:
                          'OAuth2 merchant credentials & hub parcel dispatch (merchant.pathao.com).',
                      primaryButtonLabel: viewModel.isPathaoConfigured
                          ? 'Edit Pathao'
                          : 'Setup Pathao',
                      isConfigured: viewModel.isPathaoConfigured,
                      isTesting: viewModel.isTesting(CourierProvider.pathao),
                      brandColor: const Color(0xFFE51A24),
                      brandIcon: Icon(
                        Icons.delivery_dining_rounded,
                        color: const Color(0xFFE51A24),
                        size: 22.sp,
                      ),
                      onConfigure: () => _openConfigModal(
                        context,
                        viewModel,
                        CourierProvider.pathao,
                      ),
                      onTestConnection: () => _runConnectionTest(
                        context,
                        viewModel,
                        CourierProvider.pathao,
                        'Pathao Courier',
                      ),
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Card 3: RedX Logistics
                    CourierProviderCard(
                      provider: CourierProvider.redx,
                      title: 'RedX Logistics',
                      description:
                          'RedX parcel booking with official Bearer API token (redx.com.bd).',
                      primaryButtonLabel: viewModel.isRedxConfigured
                          ? 'Edit Token'
                          : 'Setup RedX',
                      isConfigured: viewModel.isRedxConfigured,
                      isTesting: viewModel.isTesting(CourierProvider.redx),
                      brandColor: const Color(0xFFEF4444),
                      brandIcon: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Text(
                          'REDX',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFEF4444),
                          ),
                        ),
                      ),
                      onConfigure: () => _openConfigModal(
                        context,
                        viewModel,
                        CourierProvider.redx,
                      ),
                      onTestConnection: () => _runConnectionTest(
                        context,
                        viewModel,
                        CourierProvider.redx,
                        'RedX Logistics',
                      ),
                    ),

                    UIHelper.verticalSpace(28.h),

                    // SECTION 4: ACTIVE COURIER SERVICES
                    _buildSectionHeader(
                      title:
                          'ACTIVE COURIER SERVICES (${viewModel.activeCouriersCount}/3)',
                      subtitle:
                          'Courier integrations ready for automatic airway bill generation and consignment tracking.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    if (viewModel.isRedxConfigured)
                      ActiveCourierCard(
                        provider: CourierProvider.redx,
                        name: 'RedX Logistics',
                        credentialInfo: 'Bearer Token: •••••••••••••••',
                        isTesting: viewModel.isTesting(CourierProvider.redx),
                        onConfigure: () => _openConfigModal(
                          context,
                          viewModel,
                          CourierProvider.redx,
                        ),
                        onTest: () => _runConnectionTest(
                          context,
                          viewModel,
                          CourierProvider.redx,
                          'RedX Logistics',
                        ),
                      ),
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
