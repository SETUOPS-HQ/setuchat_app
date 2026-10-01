import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../chat/models/chat_message_model.dart';
import '../view_models/inbox_view_model.dart';
import 'widgets/inbox_conversation_card.dart';
import 'widgets/inbox_filter_bar.dart';
import 'widgets/inbox_header.dart';
import 'widgets/inbox_search_bar.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<InboxViewModel>(
      create: (_) => locator.isRegistered<InboxViewModel>()
          ? locator<InboxViewModel>()
          : InboxViewModel(),
      child: const _InboxViewContent(),
    );
  }
}

class _InboxViewContent extends StatelessWidget {
  const _InboxViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InboxViewModel>();
    final conversations = viewModel.filteredConversations;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Centered Header (Title & Subtitle)
            const InboxHeader(),

            UIHelper.verticalSpace(4.h),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 100.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Filter Row: All Contacts + All Channels + Refresh
                    InboxFilterBar(viewModel: viewModel),

                    UIHelper.verticalSpace(12.h),

                    // Search Bar
                    InboxSearchBar(viewModel: viewModel),

                    UIHelper.verticalSpace(10.h),

                    // Right-aligned "View All" Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            viewModel.clearSearch();
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 4.w,
                              vertical: 4.h,
                            ),
                            child: Text(
                              'View All',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.5.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00A3FF),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(6.h),

                    // Conversation List Items
                    if (conversations.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 40.h),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.chat_bubble_outline_rounded,
                                color: Colors.white.withValues(alpha: 0.3),
                                size: 48.sp,
                              ),
                              UIHelper.verticalSpace(12.h),
                              Text(
                                'No conversations found',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white.withValues(alpha: 0.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: conversations.length,
                        itemBuilder: (context, index) {
                          final item = conversations[index];
                          return InboxConversationCard(
                            conversation: item,
                            onTap: () {
                              viewModel.markAsRead(item.id);
                              NavigationService.navigateToWithObject(
                                Routes.chatScreen,
                                CustomerChatProfile(
                                  name: item.customerName,
                                  platform: item.channel,
                                  avatarPath: item.avatarPath,
                                  location: 'Mirpur 1, Dhaka',
                                  customerId: '39124231470523686',
                                ),
                              );
                            },
                          );
                        },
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
