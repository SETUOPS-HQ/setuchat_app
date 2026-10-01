import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/home_view_model.dart';
import 'widgets/active_support_staff_card.dart';
import 'widgets/home_header.dart';
import 'widgets/metrics_grid.dart';
import 'widgets/overview_filter_row.dart';
import 'widgets/plan_trial_card.dart';
import 'widgets/platform_channels_card.dart';
import 'widgets/total_conversations_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeViewModel>(
      create: (_) => locator.isRegistered<HomeViewModel>()
          ? locator<HomeViewModel>()
          : HomeViewModel(),
      child: const _HomeViewContent(),
    );
  }
}

class _HomeViewContent extends StatelessWidget {
  const _HomeViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 100.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Header: User avatar, online indicator, greeting, name, bell badge
              HomeHeader(viewModel: viewModel),

              UIHelper.verticalSpace(14.h),

              // 2. Plan / Trial Subscription Card (Free Trial, TRIAL_EXPIRED / 30 days left, Quota, Reactivate Plan)
              PlanTrialCard(
                viewModel: viewModel,
                onReactivateTap: () {
                  // Reactivate plan action
                },
              ),

              UIHelper.verticalSpace(14.h),

              // 3. Overview Header with Time Filter Dropdown
              OverviewFilterRow(viewModel: viewModel),

              UIHelper.verticalSpace(14.h),

              // 4. Hero Card: Total Conversations with statuses & view all button
              const TotalConversationsCard(),

              UIHelper.verticalSpace(16.h),

              // 4. 2x2 Metric Cards: Solved by AI, Solved by Human, Booking & Revenue, Total Clients
              const MetricsGrid(),

              UIHelper.verticalSpace(16.h),

              // 5. Platform Channels Card (WhatsApp, Messenger, Instagram, Webchat)
              const PlatformChannelsCard(),

              UIHelper.verticalSpace(16.h),

              // 6. Active Support Staff Card
              const ActiveSupportStaffCard(),

              UIHelper.verticalSpace(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
