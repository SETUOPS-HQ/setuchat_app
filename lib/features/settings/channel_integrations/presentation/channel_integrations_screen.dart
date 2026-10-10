import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/channel_integrations/models/channel_models.dart';
import 'package:setuchat/features/settings/channel_integrations/view_models/channel_integrations_view_model.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/channel_card.dart';
import 'widgets/connected_account_card.dart';
import 'widgets/embed_widget_dialog.dart';
import 'widgets/manual_token_dialog.dart';
import 'widgets/webhook_endpoint_card.dart';

class ChannelIntegrationsScreen extends StatelessWidget {
  const ChannelIntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ChannelIntegrationsViewModel>(
      create: (_) => locator.isRegistered<ChannelIntegrationsViewModel>()
          ? locator<ChannelIntegrationsViewModel>()
          : ChannelIntegrationsViewModel(),
      child: const _ChannelIntegrationsContent(),
    );
  }
}

class _ChannelIntegrationsContent extends StatelessWidget {
  const _ChannelIntegrationsContent();

  void _showDisconnectDialog(
    BuildContext context, {
    required String title,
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
          'Disconnect Channel',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to disconnect $title? Incoming customer messages will no longer sync to your SetuChat inbox.',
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
                    side: const BorderSide(color: Color(0xFFFF5252), width: 0.8),
                  ),
                  duration: const Duration(seconds: 2),
                  content: Text(
                    '$title disconnected successfully.',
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

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChannelIntegrationsViewModel>();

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
                      'Channel Integrations',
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
                    // SECTION 1: CONNECT MESSAGING CHANNEL
                    _buildSectionHeader(
                      title: 'CONNECT MESSAGING CHANNEL',
                      subtitle:
                          'Connect your official social media pages and business accounts via 1-Click Meta OAuth or manual API tokens.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    // Card 1: Facebook Messenger
                    ChannelCard(
                      type: ChannelType.messenger,
                      title: 'Facebook Messenger',
                      description:
                          '2-way live messaging for Facebook Pages with automated AI replies & catalog sync.',
                      iconPath: Assets.icons.messenger,
                      iconColor: const Color(0xFF0084FF),
                      badgeText: viewModel.isMessengerConnected
                          ? 'Connected'
                          : 'Not Connected',
                      badgeColor: viewModel.isMessengerConnected
                          ? const Color(0xFF00E5A3)
                          : Colors.white54,
                      isConnected: viewModel.isMessengerConnected,
                      connectedPageName: viewModel.isMessengerConnected
                          ? viewModel.connectedMessengerPage
                          : null,
                      onPrimaryAction: () async {
                        await viewModel.connectChannel1Click(ChannelType.messenger);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Facebook Messenger connected!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      onSecondaryAction: () {
                        ManualTokenDialog.show(
                          context,
                          type: ChannelType.messenger,
                          onSave: (name, token) {
                            viewModel.saveManualToken(
                              type: ChannelType.messenger,
                              token: token,
                              pageName: name,
                            );
                          },
                        );
                      },
                      onDisconnect: () {
                        _showDisconnectDialog(
                          context,
                          title: 'Facebook Messenger',
                          onConfirm: () => viewModel.disconnectAccount('fb_1'),
                        );
                      },
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Card 2: Instagram Direct
                    ChannelCard(
                      type: ChannelType.instagram,
                      title: 'Instagram Direct',
                      description:
                          'Direct messages, story replies, and customer inquiries from Instagram.',
                      iconPath: Assets.icons.instagram,
                      iconColor: const Color(0xFFE1306C),
                      badgeText: viewModel.isInstagramConnected
                          ? 'Connected'
                          : '1-Click',
                      badgeColor: viewModel.isInstagramConnected
                          ? const Color(0xFF00E5A3)
                          : const Color(0xFFE1306C),
                      isConnected: viewModel.isInstagramConnected,
                      onPrimaryAction: () async {
                        await viewModel.connectChannel1Click(ChannelType.instagram);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Instagram Direct connected!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      onSecondaryAction: () {
                        ManualTokenDialog.show(
                          context,
                          type: ChannelType.instagram,
                          onSave: (name, token) {
                            viewModel.saveManualToken(
                              type: ChannelType.instagram,
                              token: token,
                              pageName: name,
                            );
                          },
                        );
                      },
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Card 3: WhatsApp Business
                    ChannelCard(
                      type: ChannelType.whatsapp,
                      title: 'WhatsApp Business',
                      description:
                          'Official Meta Cloud API for high-volume chats and automated notifications.',
                      iconPath: Assets.icons.whatsapp,
                      iconColor: const Color(0xFF25D366),
                      badgeText: viewModel.isWhatsAppConnected
                          ? 'Connected'
                          : '1-Click',
                      badgeColor: const Color(0xFF25D366),
                      isConnected: viewModel.isWhatsAppConnected,
                      onPrimaryAction: () async {
                        await viewModel.connectChannel1Click(ChannelType.whatsapp);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('WhatsApp Business connected!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      onSecondaryAction: () {
                        ManualTokenDialog.show(
                          context,
                          type: ChannelType.whatsapp,
                          onSave: (name, token) {
                            viewModel.saveManualToken(
                              type: ChannelType.whatsapp,
                              token: token,
                              pageName: name,
                            );
                          },
                        );
                      },
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Card 4: WebChat Widget
                    ChannelCard(
                      type: ChannelType.webchat,
                      title: 'WebChat Widget',
                      description:
                          'Embeddable live chat widget snippet (< 3.1 KB) for Shopify, WordPress, or custom sites.',
                      iconPath: Assets.icons.website,
                      iconColor: const Color(0xFF00C7F2),
                      badgeText: 'Embeddable',
                      badgeColor: const Color(0xFF00C7F2),
                      isConnected: viewModel.isWebChatConnected,
                      onPrimaryAction: () => EmbedWidgetDialog.show(context),
                    ),

                    UIHelper.verticalSpace(28.h),

                    // SECTION 2: CONNECTED ACCOUNTS
                    _buildSectionHeader(
                      title:
                          'CONNECTED ACCOUNTS (${viewModel.connectedAccounts.length})',
                      subtitle:
                          'Active messaging accounts linked to your SetuChat omnichannel inbox.',
                    ),
                    UIHelper.verticalSpace(12.h),

                    // Notice Banner with Reset Facebook Permissions Button
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFF071424),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: const Color(0xFF162E4A),
                          width: 0.8,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: const Color(0xFF00C7F2),
                                size: 16.sp,
                              ),
                              UIHelper.horizontalSpace(8.w),
                              Expanded(
                                child: Text(
                                  'Messages received on these channels will automatically be replied to by AI if toggled ON.',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white.withValues(alpha: 0.75),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(10.h),
                          Align(
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: viewModel.isResettingPermissions
                                  ? null
                                  : () async {
                                      await viewModel
                                          .resetFacebookPermissions();
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Facebook permissions re-verified successfully!',
                                            ),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    },
                              borderRadius: BorderRadius.circular(6.r),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6.w,
                                  vertical: 4.h,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.refresh_rounded,
                                        size: 14.sp,
                                        color: const Color(0xFF00C7F2),
                                      ),
                                      UIHelper.horizontalSpace(6.w),
                                      Text(
                                        viewModel.isResettingPermissions
                                            ? 'Resetting...'
                                            : 'Reset Facebook Permissions',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11.5.sp,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xFF00C7F2),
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

                    UIHelper.verticalSpace(12.h),

                    // Connected Accounts List
                    if (viewModel.connectedAccounts.isEmpty) ...[
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24.r),
                        decoration: BoxDecoration(
                          color: const Color(0xFF081422),
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: const Color(0xFF14273E),
                            width: 0.8,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'No active messaging accounts connected yet.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.5.sp,
                              color: Colors.white54,
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      ...viewModel.connectedAccounts.map((account) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: ConnectedAccountCard(
                            account: account,
                            onToggleAi: () => viewModel.toggleAi(account.id),
                            onSync: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${account.name} permissions synced successfully.',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            onDisconnect: () {
                              _showDisconnectDialog(
                                context,
                                title: account.name,
                                onConfirm: () =>
                                    viewModel.disconnectAccount(account.id),
                              );
                            },
                          ),
                        );
                      }),
                    ],

                    UIHelper.verticalSpace(28.h),

                    // SECTION 3: META WEBHOOK INTEGRATION ENDPOINT
                    _buildSectionHeader(
                      title: 'META WEBHOOK INTEGRATION ENDPOINT',
                      subtitle:
                          'Paste these values into your Meta App Developer Portal (Messenger & WhatsApp Webhook Settings).',
                    ),
                    UIHelper.verticalSpace(12.h),

                    WebhookEndpointCard(
                      callbackUrl: viewModel.callbackUrl,
                      verifyToken: viewModel.verifyToken,
                      isPinging: viewModel.isPingingWebhook,
                      pingResult: viewModel.pingResult,
                      onPing: viewModel.pingWebhook,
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
