import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../models/chat_message_model.dart';
import '../view_models/chat_view_model.dart';
import 'widgets/ai_escalation_takeover_bar.dart';
import 'widgets/chat_action_toolbar.dart';
import 'widgets/chat_header.dart';
import 'widgets/chat_input_bar.dart';
import 'widgets/chat_message_bubble.dart';
import 'widgets/chat_modals.dart';
import 'widgets/conversation_closed_bar.dart';

class ChatScreen extends StatelessWidget {
  final CustomerChatProfile? profile;

  const ChatScreen({super.key, this.profile});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ChatViewModel>(
      create: (_) => locator.isRegistered<ChatViewModel>()
          ? locator<ChatViewModel>()
          : ChatViewModel(profile: profile),
      child: const _ChatViewContent(),
    );
  }
}

class _ChatViewContent extends StatelessWidget {
  const _ChatViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChatViewModel>();
    final messages = viewModel.messages;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Custom Header
            ChatHeader(
              viewModel: viewModel,
              onOpenQuickActions: () {
                ChatModals.showQuickActionsSheet(context, viewModel);
              },
            ),

            // 2. Action Toolbar (Book, Assign, Tags, Customer Intelligence)
            ChatActionToolbar(
              isAppointment: viewModel.isAppointment,
              tagCount: viewModel.currentTags.length,
              onBookTap: () {
                ChatModals.showBookingDialog(context, viewModel);
              },
              onAssignTap: () {
                ChatModals.showAssignDialog(context, viewModel);
              },
              onTagsTap: () {
                ChatModals.showTagsDialog(context, viewModel);
              },
              onCustomerDetailsTap: () {
                ChatModals.showCustomerDetailsSheet(context, viewModel);
              },
            ),

            // 3. Chat Messages Area
            Expanded(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: ListView.builder(
                  controller: viewModel.scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    return ChatMessageBubble(
                      message: msg,
                      customerAvatar: viewModel.customerProfile.avatarPath,
                    );
                  },
                ),
              ),
            ),

            // 3. Smart Chat Input Bar / AI Takeover / Closed State Container
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, 0.15),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: _buildBottomWidget(context, viewModel),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomWidget(BuildContext context, ChatViewModel viewModel) {
    if (viewModel.isClosed) {
      return ConversationClosedBar(
        key: const ValueKey('conversation_closed_bar'),
        onReopen: viewModel.reopenConversation,
      );
    }

    if (viewModel.isAiMode) {
      return AiEscalationTakeoverBar(
        key: const ValueKey('ai_takeover_bar'),
        onAcceptChat: viewModel.acceptChatAndTakeOver,
      );
    }

    return ChatInputBar(
      key: const ValueKey('chat_input_bar'),
      viewModel: viewModel,
      onOpenCatalog: () {
        ChatModals.showCatalogModal(context, viewModel);
      },
      onOpenFileUpload: () {
        ChatModals.showFileUploadModal(context, viewModel);
      },
    );
  }
}
