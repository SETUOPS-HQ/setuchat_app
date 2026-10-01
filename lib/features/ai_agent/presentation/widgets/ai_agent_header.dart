import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/ai_agent_view_model.dart';

class AiAgentHeader extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const AiAgentHeader({super.key, this.showBackButton = false, this.onBack});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 10.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Centered Title (Strictly matching Notification screen structure)
          Stack(
            alignment: Alignment.center,
            children: [
              if (showBackButton)
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                  ),
                ),

              // Centered Title & Subtitle
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: showBackButton ? 44.w : 0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'AI Agent',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                    Text(
                      'Manage AI Knowledge & Behavior',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // 2. Mobile Action Bar: Assistant Badge + Test Agent & Save Changes
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1924),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  // Assistant Badge: [A] Assistant1
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.c0C8DF8.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: AppColors.c0C8DF8.withValues(alpha: 0.35),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 16.r,
                          height: 16.r,
                          decoration: const BoxDecoration(
                            color: AppColors.c0C8DF8,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            viewModel.assistantInitial,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Text(
                          viewModel.agentName,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.horizontalSpace(16.w),

                  // Test Agent Button
                  GestureDetector(
                    onTap: () {
                      NavigationService.navigateTo(Routes.testSimulatorScreen);
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 13.sp,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                          UIHelper.horizontalSpace(4.w),
                          Text(
                            'Test Agent',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.horizontalSpace(8.w),

                  // Save Changes Button
                  // GestureDetector(
                  //   onTap: viewModel.isSaving
                  //       ? null
                  //       : () async {
                  //           final success = await viewModel.saveChanges();
                  //           if (context.mounted && success) {
                  //             ScaffoldMessenger.of(context).showSnackBar(
                  //               SnackBar(
                  //                 content: Row(
                  //                   children: [
                  //                     const Icon(
                  //                       Icons.check_circle_rounded,
                  //                       color: Color(0xFF00E676),
                  //                       size: 18,
                  //                     ),
                  //                     SizedBox(width: 8.w),
                  //                     const Text(
                  //                       'AI Agent changes saved successfully',
                  //                       style: TextStyle(fontFamily: 'Poppins'),
                  //                     ),
                  //                   ],
                  //                 ),
                  //                 backgroundColor: const Color(0xFF0D1924),
                  //                 duration: const Duration(seconds: 2),
                  //                 behavior: SnackBarBehavior.floating,
                  //               ),
                  //             );
                  //           }
                  //         },
                  //   behavior: HitTestBehavior.opaque,
                  //   child: Container(
                  //     padding: EdgeInsets.symmetric(
                  //       horizontal: 10.w,
                  //       vertical: 5.h,
                  //     ),
                  //     decoration: BoxDecoration(
                  //       gradient: const LinearGradient(
                  //         colors: [Color(0xFF078DFB), Color(0xFF06C8F7)],
                  //       ),
                  //       borderRadius: BorderRadius.circular(8.r),
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: const Color(0xFF078DFB).withValues(alpha: 0.35),
                  //           blurRadius: 10,
                  //           offset: const Offset(0, 3),
                  //         ),
                  //       ],
                  //     ),
                  //     child: viewModel.isSaving
                  //         ? SizedBox(
                  //             width: 14.r,
                  //             height: 14.r,
                  //             child: const CircularProgressIndicator(
                  //               strokeWidth: 2,
                  //               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  //             ),
                  //           )
                  //         : Row(
                  //             mainAxisSize: MainAxisSize.min,
                  //             children: [
                  //               Icon(
                  //                 Icons.check_rounded,
                  //                 size: 13.sp,
                  //                 color: Colors.white,
                  //               ),
                  //               UIHelper.horizontalSpace(4.w),
                  //               Text(
                  //                 'Save Changes',
                  //                 style: TextStyle(
                  //                   fontFamily: 'Poppins',
                  //                   fontSize: 11.sp,
                  //                   fontWeight: FontWeight.w600,
                  //                   color: Colors.white,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),

          UIHelper.verticalSpace(14.h),

          // 3. Tab Bar (Knowledge Base, Configure & Persona, Human Handover)
          _buildTabBar(context, viewModel),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, AiAgentViewModel viewModel) {
    final tabs = ['Knowledge Base', 'Configure & Persona', 'Human Handover'];

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1,
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = viewModel.selectedTabIndex == index;
            return GestureDetector(
              onTap: () => viewModel.setTab(index),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected
                          ? AppColors.c0C8DF8
                          : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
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
    );
  }
}
