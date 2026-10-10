import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../account_settings/presentation/widgets/account_gradient_button.dart';
import '../models/team_member_model.dart';
import '../view_models/team_management_view_model.dart';
import 'widgets/department_card.dart';
import 'widgets/invite_team_member_dialog.dart';
import 'widgets/team_member_card.dart';

class TeamManagementScreen extends StatelessWidget {
  const TeamManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TeamManagementViewModel>(
      create: (_) => locator.isRegistered<TeamManagementViewModel>()
          ? locator<TeamManagementViewModel>()
          : TeamManagementViewModel(),
      child: const _TeamManagementContent(),
    );
  }
}

class _TeamManagementContent extends StatefulWidget {
  const _TeamManagementContent();

  @override
  State<_TeamManagementContent> createState() => _TeamManagementContentState();
}

class _TeamManagementContentState extends State<_TeamManagementContent> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddDepartmentDialog(
    BuildContext context,
    TeamManagementViewModel viewModel,
  ) {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0A1524),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1B3552), width: 1),
        ),
        title: Text(
          'Add Department',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        content: TextField(
          controller: nameController,
          autofocus: true,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.sp,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            hintText: 'e.g. Finance, Logistics',
            hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              color: Colors.white30,
            ),
            filled: true,
            fillColor: const Color(0xFF060E18),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Color(0xFF182D42)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Color(0xFF182D42)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Color(0xFF0C8DF8)),
            ),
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
                color: Colors.white60,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final text = nameController.text.trim();
              if (text.isNotEmpty) {
                viewModel.addDepartment(text);
                Navigator.of(ctx).pop();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0C8DF8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Add',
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
    final viewModel = context.watch<TeamManagementViewModel>();
    final filteredMembers = viewModel.filteredMembers;
    final filteredDepartments = viewModel.filteredDepartments;

    final tabs = [
      'Employees (${viewModel.allMembers.length})',
      'Departments (${viewModel.allDepartments.length})',
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Header: Back Button + Title
              Row(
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
                          'Team Management',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.2,
                          ),
                        ),
                        // UIHelper.verticalSpace(1.h),
                        // Text(
                        //   'Manage support agents, roles, and departments',
                        //   maxLines: 1,
                        //   overflow: TextOverflow.ellipsis,
                        //   style: TextStyle(
                        //     fontFamily: 'Poppins',
                        //     fontSize: 11.5.sp,
                        //     color: Colors.white.withValues(alpha: 0.55),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(16.h),

              // 2. Search & Invite Button Row (Responsive Mobile)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: viewModel.setSearchQuery,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search employees...',
                        hintStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          color: Colors.white30,
                        ),
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: Colors.white54,
                          size: 18.sp,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  Icons.clear_rounded,
                                  color: Colors.white54,
                                  size: 16.sp,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  viewModel.setSearchQuery('');
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: const Color(0xFF091422),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 10.h,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(
                            color: Color(0xFF152A3F),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(
                            color: Color(0xFF152A3F),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(
                            color: Color(0xFF0C8DF8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  AccountGradientButton(
                    text: 'Invite',
                    icon: Icons.add_rounded,
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    onTap: () =>
                        InviteTeamMemberDialog.show(context, viewModel),
                  ),
                ],
              ),

              UIHelper.verticalSpace(16.h),

              // 3. Tab Bar (Employees vs Departments)
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF132337), width: 1.5),
                  ),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(tabs.length, (index) {
                      final isSelected = viewModel.selectedTabIndex == index;
                      return InkWell(
                        onTap: () => viewModel.setTabIndex(index),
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
                            tabs[index],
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

              UIHelper.verticalSpace(14.h),

              // 4. Tab Views using IndexedStack for zero lag
              IndexedStack(
                index: viewModel.selectedTabIndex,
                children: [
                  // Tab 0: Employees
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status Filters: Active | Invited | Retired
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                          children: TeamMemberStatus.values.map((status) {
                            final isSelected =
                                viewModel.selectedStatusFilter == status;
                            return Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: InkWell(
                                onTap: () => viewModel.setStatusFilter(status),
                                borderRadius: BorderRadius.circular(16.r),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 14.w,
                                    vertical: 6.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF0B263D)
                                        : const Color(0xFF091422),
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(
                                      color: isSelected
                                          ? const Color(0xFF00C7F2)
                                          : const Color(0xFF152A3F),
                                      width: 1.r,
                                    ),
                                  ),
                                  child: Text(
                                    status.label,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.sp,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: isSelected
                                          ? const Color(0xFF00C7F2)
                                          : Colors.white70,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      UIHelper.verticalSpace(14.h),

                      // Member Cards
                      if (filteredMembers.isEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 40.h),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Icon(
                                Icons.group_off_outlined,
                                color: Colors.white24,
                                size: 40.sp,
                              ),
                              UIHelper.verticalSpace(10.h),
                              Text(
                                'No members found in this category',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.sp,
                                  color: Colors.white38,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ...filteredMembers.map(
                          (m) =>
                              TeamMemberCard(member: m, viewModel: viewModel),
                        ),

                      UIHelper.verticalSpace(10.h),

                      // Footer count
                      Text(
                        'Showing ${filteredMembers.length} ${filteredMembers.length == 1 ? "member" : "members"}',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          color: Colors.white38,
                        ),
                      ),
                    ],
                  ),

                  // Tab 1: Departments
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Active Departments',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(8.w),
                          AccountGradientButton(
                            text: 'Add Department',
                            icon: Icons.add_rounded,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 7.h,
                            ),
                            onTap: () =>
                                _showAddDepartmentDialog(context, viewModel),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(14.h),
                      if (filteredDepartments.isEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 40.h),
                          alignment: Alignment.center,
                          child: Text(
                            'No departments found',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.sp,
                              color: Colors.white38,
                            ),
                          ),
                        )
                      else
                        ...filteredDepartments.map(
                          (dept) => TeamDepartmentCard(
                            department: dept,
                            viewModel: viewModel,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
