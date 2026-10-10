import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/di.dart';
import '../../../helpers/ui_helpers.dart';
import '../account_settings/presentation/account_settings_screen.dart';
import '../automation_workflows/presentation/automation_workflows_screen.dart';
import '../channel_integrations/presentation/channel_integrations_screen.dart';
import '../ecommerce_integrations/presentation/ecommerce_integrations_screen.dart';
import '../courier_integrations/presentation/courier_integrations_screen.dart';
import '../billing_payments/presentation/billing_payments_screen.dart';
import '../general_preferences/presentation/general_preferences_screen.dart';
import '../team_management/presentation/team_management_screen.dart';
import '../help_center/presentation/help_center_screen.dart';
import '../privacy_policy/presentation/privacy_policy_screen.dart';
import '../terms_conditions/presentation/terms_conditions_screen.dart';
import '../view_models/settings_view_model.dart';
import 'widgets/delete_account_dialog.dart';
import 'widgets/logout_dialog.dart';
import 'widgets/settings_profile_card.dart';
import 'widgets/settings_section_card.dart';
import 'widgets/settings_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SettingsViewModel>(
      create: (_) => locator.isRegistered<SettingsViewModel>()
          ? locator<SettingsViewModel>()
          : SettingsViewModel(),
      child: const _SettingsViewContent(),
    );
  }
}

class _SettingsViewContent extends StatelessWidget {
  const _SettingsViewContent();

  void _onOptionTapped(BuildContext context, String title, String description) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              color: const Color(0xFF00C7F2),
              size: 18.sp,
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                '$title: $description',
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

  void _showInfoModal(
    BuildContext context,
    String title,
    IconData icon,
    Color iconColor,
    String description,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1522),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          border: Border.all(color: const Color(0xFF1B324B), width: 1.r),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(icon, color: iconColor, size: 20.sp),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(12.h),
              Text(
                description,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
              UIHelper.verticalSpace(18.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0C8DF8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 11.h),
                  ),
                  child: Text(
                    'Got it',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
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
    final viewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Static Top Header (Centered matching other screens)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0.h, 16.w, 12.h),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Settings',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    UIHelper.verticalSpace(3.h),
                    Text(
                      'Workspace configurations, preferences & integrations',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. Scrollable Content Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 100.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile / Workspace Hero Card
                    SettingsProfileCard(
                      viewModel: viewModel,
                      onTap: () => Navigator.of(context).push(
                        SmoothSlidePageRoute(
                          child: const AccountSettingsScreen(),
                          settings: const RouteSettings(
                            name: Routes.accountSettingsScreen,
                          ),
                        ),
                      ),
                    ),

                    UIHelper.verticalSpace(20.h),

                    // Section 1: Account & Organization
                    SettingsSectionCard(
                      title: 'Account & Organization',
                      children: [
                        SettingsTile(
                          icon: Icons.person_outline_rounded,
                          iconColor: const Color(0xFF00C7F2),
                          title: 'Account Settings',
                          subtitle: 'Personal profile, email & credentials',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const AccountSettingsScreen(),
                              settings: const RouteSettings(
                                name: Routes.accountSettingsScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.groups_outlined,
                          iconColor: const Color(0xFF8B5CF6),
                          title: 'Team Management',
                          subtitle:
                              'Invite staff members & assign role permissions',
                          badgeText: 'Staff',
                          badgeColor: const Color(0xFF8B5CF6),
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const TeamManagementScreen(),
                              settings: const RouteSettings(
                                name: Routes.teamManagementScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.credit_card_rounded,
                          iconColor: const Color(0xFF00E5A3),
                          title: 'Billing & Payments',
                          subtitle:
                              'Subscription plan, invoices & payment cards',
                          badgeText: 'Active',
                          badgeColor: const Color(0xFF00E5A3),
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const BillingPaymentsScreen(),
                              settings: const RouteSettings(
                                name: Routes.billingPaymentsScreen,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Section 2: Preferences & Automation
                    SettingsSectionCard(
                      title: 'Preferences & Automation',
                      children: [
                        SettingsTile(
                          icon: Icons.tune_rounded,
                          iconColor: const Color(0xFF0C8DF8),
                          title: 'General Preferences',
                          subtitle: 'Theme, notification alerts & language',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const GeneralPreferencesScreen(),
                              settings: const RouteSettings(
                                name: Routes.generalPreferencesScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.bolt_rounded,
                          iconColor: const Color(0xFFFFA726),
                          title: 'Automation & Workflows',
                          subtitle: 'AI chatbot triggers & auto-reply rules',
                          badgeText: 'Active',
                          badgeColor: const Color(0xFFFFA726),
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const AutomationWorkflowsScreen(),
                              settings: const RouteSettings(
                                name: Routes.automationWorkflowsScreen,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Section 3: Integrations & Connections
                    SettingsSectionCard(
                      title: 'Integrations & Connections',
                      children: [
                        SettingsTile(
                          icon: Icons.hub_outlined,
                          iconColor: const Color(0xFF06C8F7),
                          title: 'Channel Integrations',
                          subtitle: 'WhatsApp, Messenger, Instagram & Web Chat',
                          badgeText: '4 Linked',
                          badgeColor: const Color(0xFF06C8F7),
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const ChannelIntegrationsScreen(),
                              settings: const RouteSettings(
                                name: Routes.channelIntegrationsScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.storefront_outlined,
                          iconColor: const Color(0xFF00E5A3),
                          title: 'E-commerce Integrations',
                          subtitle:
                              'Shopify, WooCommerce & custom catalog sync',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const EcommerceIntegrationsScreen(),
                              settings: const RouteSettings(
                                name: Routes.ecommerceIntegrationsScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.local_shipping_outlined,
                          iconColor: const Color(0xFFFF9100),
                          title: 'Courier Integrations',
                          subtitle: 'Steadfast, Pathao, RedX & parcel tracking',
                          badgeText: '2 Configured',
                          badgeColor: const Color(0xFFFF9100),
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const CourierIntegrationsScreen(),
                              settings: const RouteSettings(
                                name: Routes.courierIntegrationsScreen,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Section 4: Support & Legal
                    SettingsSectionCard(
                      title: 'Support & Legal',
                      children: [
                        SettingsTile(
                          icon: Icons.help_outline_rounded,
                          iconColor: const Color(0xFF00B4FF),
                          title: 'Setu Help center',
                          subtitle: 'Guides, knowledge base & 24/7 helpdesk',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const HelpCenterScreen(),
                              settings: const RouteSettings(
                                name: Routes.helpCenterScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.shield_outlined,
                          iconColor: const Color(0xFF06DEB7),
                          title: 'Privacy policy',
                          subtitle:
                              'Data protection standards & personal data policy',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const PrivacyPolicyScreen(),
                              settings: const RouteSettings(
                                name: Routes.privacyPolicyScreen,
                              ),
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.description_outlined,
                          iconColor: const Color(0xFF7C90A2),
                          title: 'Terms & conditions',
                          subtitle: 'Platform usage agreement & service terms',
                          onTap: () => Navigator.of(context).push(
                            SmoothSlidePageRoute(
                              child: const TermsConditionsScreen(),
                              settings: const RouteSettings(
                                name: Routes.termsConditionsScreen,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Section 5: Account Actions & Danger Zone
                    SettingsSectionCard(
                      title: 'Account Actions',
                      isDestructive: true,
                      children: [
                        SettingsTile(
                          icon: Icons.logout_rounded,
                          iconColor: const Color(0xFFFFB300),
                          title: 'Log Out',
                          subtitle: 'End your session on this mobile device',
                          onTap: () => LogoutDialog.show(context, viewModel),
                        ),
                        SettingsTile(
                          icon: Icons.delete_forever_rounded,
                          iconColor: const Color(0xFFFF5252),
                          title: 'Delete Account',
                          subtitle: 'Permanently erase workspace & logs',
                          isDestructive: true,
                          onTap: () =>
                              DeleteAccountDialog.show(context, viewModel),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(10.h),

                    // App Version Footer
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7.r,
                                height: 7.r,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF00E5A3),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              UIHelper.horizontalSpace(6.w),
                              Flexible(
                                child: Text(
                                  'SetuChat a Business of SetuOps',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white70,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            viewModel.appVersion,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              color: Colors.white38,
                            ),
                          ),
                        ],
                      ),
                    ),

                    UIHelper.verticalSpace(10.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
