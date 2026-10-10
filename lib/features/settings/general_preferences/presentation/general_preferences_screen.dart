import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/features/settings/general_preferences/models/business_model_archetype.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/business_archetype_card.dart';
import 'widgets/localization_card.dart';
import 'widgets/operating_schedule_card.dart';
import 'widgets/sla_escalation_card.dart';
import 'widgets/workspace_profile_card.dart';

class GeneralPreferencesScreen extends StatelessWidget {
  const GeneralPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<GeneralPreferencesViewModel>(
      create: (_) => locator.isRegistered<GeneralPreferencesViewModel>()
          ? locator<GeneralPreferencesViewModel>()
          : GeneralPreferencesViewModel(),
      child: const _GeneralPreferencesContent(),
    );
  }
}

class _GeneralPreferencesContent extends StatelessWidget {
  const _GeneralPreferencesContent();

  void _handleSave(
    BuildContext context,
    GeneralPreferencesViewModel viewModel,
  ) async {
    await viewModel.savePreferences();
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
                  'General preferences saved successfully!',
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
    final viewModel = context.watch<GeneralPreferencesViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top Header: Standard Back Button + Left-aligned Title & Subtitle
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'General Preferences',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
                        // UIHelper.verticalSpace(2.h),
                        // Text(
                        //   'Workspace identity, localization, operating hours & SLA',
                        //   style: TextStyle(
                        //     fontFamily: 'Poppins',
                        //     fontSize: 11.5.sp,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.white.withValues(alpha: 0.65),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. Scrollable Content Body (Full support for long scrolling without omitting anything)
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 40.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section 1: Workspace Profile
                    WorkspaceProfileCard(viewModel: viewModel),

                    UIHelper.verticalSpace(22.h),

                    // Section 2: Localization & Regional Formats
                    LocalizationCard(viewModel: viewModel),

                    UIHelper.verticalSpace(22.h),

                    // Section 3: Business Model Archetype
                    Text(
                      'BUSINESS MODEL ARCHETYPE',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF7C90A2),
                        letterSpacing: 1.1,
                      ),
                    ),
                    UIHelper.verticalSpace(3.h),
                    Text(
                      'Select your operational model. SetuChat dynamically adapts orders, catalogs, courier logistics, and AI autonomous sales behavior to fit your business.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.55),
                        height: 1.35,
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),

                    // Archetype selectable cards stacked vertically
                    ...BusinessModelArchetype.values.map((archetype) {
                      final isSelected =
                          viewModel.selectedArchetype == archetype;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: BusinessArchetypeCard(
                          archetype: archetype,
                          isSelected: isSelected,
                          onTap: () =>
                              viewModel.setSelectedArchetype(archetype),
                        ),
                      );
                    }),

                    UIHelper.verticalSpace(12.h),

                    // Section 4: Operating Schedule
                    OperatingScheduleCard(viewModel: viewModel),

                    UIHelper.verticalSpace(22.h),

                    // Section 5: SLA & Escalation Targets
                    SlaEscalationCard(viewModel: viewModel),

                    UIHelper.verticalSpace(24.h),

                    // 6. Save Preferences Action Button
                    AccountGradientButton(
                      text: 'Save Preferences',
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
