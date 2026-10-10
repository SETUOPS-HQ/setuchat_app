import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/features/settings/automation_workflows/view_models/automation_workflows_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/automation_number_tile.dart';
import 'widgets/automation_section_card.dart';
import 'widgets/automation_switch_tile.dart';
import 'widgets/automation_template_field.dart';

class AutomationWorkflowsScreen extends StatelessWidget {
  const AutomationWorkflowsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AutomationWorkflowsViewModel>(
      create: (_) => locator.isRegistered<AutomationWorkflowsViewModel>()
          ? locator<AutomationWorkflowsViewModel>()
          : AutomationWorkflowsViewModel(),
      child: const _AutomationWorkflowsContent(),
    );
  }
}

class _AutomationWorkflowsContent extends StatelessWidget {
  const _AutomationWorkflowsContent();

  void _handleSave(
    BuildContext context,
    AutomationWorkflowsViewModel viewModel,
  ) async {
    await viewModel.saveSettings();
    if (context.mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF0C243B),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: const BorderSide(color: Color(0xFF00E5A3), width: 0.8),
          ),
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: const Color(0xFF00E5A3),
                size: 20.sp,
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: Text(
                  'Automation & workflow settings saved successfully!',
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
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AutomationWorkflowsViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top Header: Standard Back Button + Clean Left-aligned Title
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
                      'Automation & Workflows',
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
                    // Section 1: AI Intelligence & Tone
                    AutomationSectionCard(
                      title: 'AI INTELLIGENCE & TONE',
                      description:
                          'Configure how the AI Copilot interprets customer emotions and handles conversational etiquette.',
                      children: [
                        AutomationSwitchTile(
                          title: 'Emotional Sentiment Memory',
                          subtitle:
                              'Analyze customer tone across previous interactions to maintain consistent warmth or urgency.',
                          value: viewModel.emotionalSentimentMemory,
                          onChanged: viewModel.setEmotionalSentimentMemory,
                        ),
                        AutomationSwitchTile(
                          title: 'Automated Gratitude Responses',
                          subtitle:
                              'Automatically send a polite closing acknowledgment when customers say thank you or goodbye.',
                          value: viewModel.automatedGratitudeResponses,
                          onChanged: viewModel.setAutomatedGratitudeResponses,
                        ),
                        AutomationNumberTile(
                          title: 'Max Concurrent Active Chats',
                          subtitle:
                              'Cap on active conversations assigned to a single human agent before queueing for others.',
                          value: viewModel.maxConcurrentActiveChats,
                          unit: 'chats',
                          onChanged: viewModel.setMaxConcurrentActiveChats,
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(22.h),

                    // Section 2: Inactivity & Queue Automation
                    AutomationSectionCard(
                      title: 'INACTIVITY & QUEUE AUTOMATION',
                      description:
                          'Automate stale conversation management and prevent customer messages from getting stuck.',
                      children: [
                        AutomationNumberTile(
                          title: 'Auto-Close Inactive Conversations',
                          subtitle:
                              'Automatically mark conversation as resolved if customer has not replied within this duration.',
                          value: viewModel.autoCloseInactiveConversationsMins,
                          unit: 'mins',
                          onChanged:
                              viewModel.setAutoCloseInactiveConversationsMins,
                        ),
                        AutomationNumberTile(
                          title: 'Unassigned Escalation Rebroadcast',
                          subtitle:
                              'Re-ping active team agents if a new customer message sits unassigned past this interval.',
                          value: viewModel.unassignedEscalationRebroadcastMins,
                          unit: 'mins',
                          onChanged:
                              viewModel.setUnassignedEscalationRebroadcastMins,
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(22.h),

                    // Section 3: Facebook & Instagram Comment Automation
                    AutomationSectionCard(
                      title: 'FACEBOOK & INSTAGRAM COMMENT AUTOMATION',
                      description:
                          'Automatically reply to post comments and send instant private messages into customer inboxes to capture leads and drive orders.',
                      children: [
                        AutomationSwitchTile(
                          title: 'Public Comment Auto-Reply',
                          subtitle:
                              'Post an instant public reply beneath incoming Facebook and Instagram comments.',
                          value: viewModel.publicCommentAutoReply,
                          onChanged: viewModel.setPublicCommentAutoReply,
                        ),
                        AutomationTemplateField(
                          title: 'Public Reply Template',
                          subtitle:
                              'Public comment reply text. Supports {name} for customer name and {brand} for your store name.',
                          initialValue: viewModel.publicReplyTemplate,
                          onChanged: viewModel.setPublicReplyTemplate,
                        ),
                        AutomationSwitchTile(
                          title: 'Private Messenger DM Auto-Dispatch',
                          subtitle:
                              'Automatically send a private Direct Message to the commenter\'s inbox opening a new live chat thread in SetuChat.',
                          value: viewModel.privateMessengerDmAutoDispatch,
                          onChanged:
                              viewModel.setPrivateMessengerDmAutoDispatch,
                        ),
                        AutomationTemplateField(
                          title: 'Private DM Message Template',
                          subtitle:
                              'Initial DM message sent into customer inbox. Prompts customer for their order or details.',
                          initialValue: viewModel.privateDmMessageTemplate,
                          maxLines: 4,
                          onChanged: viewModel.setPrivateDmMessageTemplate,
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(22.h),

                    // Section 4: Away & After-Hours Auto-Reply
                    AutomationSectionCard(
                      title: 'AWAY & AFTER-HOURS AUTO-REPLY',
                      description:
                          'Send an immediate confirmation to customers when they write outside business operating hours.',
                      children: [
                        AutomationSwitchTile(
                          title: 'Enable Away Auto-Reply',
                          subtitle:
                              'Trigger an automated notice if message is received during closed hours or when all agents are offline.',
                          value: viewModel.enableAwayAutoReply,
                          onChanged: viewModel.setEnableAwayAutoReply,
                        ),
                        AutomationTemplateField(
                          title: 'Away Message Template',
                          subtitle:
                              'Response text sent to customer. Supports multi-language and unicode text.',
                          initialValue: viewModel.awayMessageTemplate,
                          onChanged: viewModel.setAwayMessageTemplate,
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(24.h),

                    // 5. Save Action Button
                    AccountGradientButton(
                      text: 'Save Automation Settings',
                      icon: Icons.check_circle_outline_rounded,
                      isLoading: viewModel.isSaving,
                      onTap: () => _handleSave(context, viewModel),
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
}
