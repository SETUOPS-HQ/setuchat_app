import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/account_settings_view_model.dart';
import 'widgets/account_hero_header.dart';
import 'widgets/date_time_tab_view.dart';
import 'widgets/general_tab_view.dart';
import 'widgets/security_tab_view.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AccountSettingsViewModel>(
      create: (_) => locator.isRegistered<AccountSettingsViewModel>()
          ? locator<AccountSettingsViewModel>()
          : AccountSettingsViewModel(),
      child: const _AccountSettingsContent(),
    );
  }
}

class _AccountSettingsContent extends StatefulWidget {
  const _AccountSettingsContent();

  @override
  State<_AccountSettingsContent> createState() =>
      _AccountSettingsContentState();
}

class _AccountSettingsContentState extends State<_AccountSettingsContent> {
  int _activeTabIndex = 0; // 0: General, 1: Date & Time, 2: Security

  final List<String> _tabs = const ['General', 'Date & Time', 'Security'];

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AccountSettingsViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Header with Back Button, Admin Badge, Monogram Avatar, User Info
              AccountHeroHeader(viewModel: viewModel),

              UIHelper.verticalSpace(16.h),

              // 2. Tab Bar Selector (Matching Web Screenshot)
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFF132337),
                      width: 1.5,
                    ),
                  ),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_tabs.length, (index) {
                      final isSelected = _activeTabIndex == index;
                      return InkWell(
                        onTap: () => setState(() => _activeTabIndex = index),
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        child: Container(
                          padding: EdgeInsets.only(
                            left: index == 0 ? 0 : 20.w,
                            right: 20.w,
                            bottom: 10.h,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: isSelected
                                    ? const Color(0xFF00C7F2)
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                            ),
                          ),
                          child: Text(
                            _tabs[index],
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5.sp,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),

              UIHelper.verticalSpace(18.h),

              // 3. Tab Content View (Instant, lag-free IndexedStack)
              IndexedStack(
                index: _activeTabIndex,
                children: [
                  GeneralTabView(viewModel: viewModel),
                  DateTimeTabView(viewModel: viewModel),
                  SecurityTabView(viewModel: viewModel),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
