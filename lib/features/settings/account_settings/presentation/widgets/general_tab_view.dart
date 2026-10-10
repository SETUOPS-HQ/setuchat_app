import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/department_model.dart';
import '../../view_models/account_settings_view_model.dart';
import 'account_gradient_button.dart';
import 'add_department_dialog.dart';

class GeneralTabView extends StatefulWidget {
  final AccountSettingsViewModel viewModel;

  const GeneralTabView({
    super.key,
    required this.viewModel,
  });

  @override
  State<GeneralTabView> createState() => _GeneralTabViewState();
}

class _GeneralTabViewState extends State<GeneralTabView> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.viewModel.name);
  }

  @override
  void didUpdateWidget(covariant GeneralTabView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.name != _nameController.text) {
      _nameController.text = widget.viewModel.name;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveName() {
    final newName = _nameController.text.trim();
    if (newName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name cannot be empty')),
      );
      return;
    }
    widget.viewModel.updateName(newName);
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
              Icons.check_circle_outline_rounded,
              color: const Color(0xFF00E5A3),
              size: 18.sp,
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Personal information updated successfully',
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

  void _confirmDeleteDepartment(DepartmentModel dept) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0A1524),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1B344F), width: 1),
        ),
        title: Text(
          'Remove Department',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "${dept.name}" from your active departments?',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white70,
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
              widget.viewModel.removeDepartment(dept.id);
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4848),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Remove',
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
    final viewModel = widget.viewModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Personal Information Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFF152A3F), width: 1.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Personal Information',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              UIHelper.verticalSpace(2.h),
              Text(
                'Manage your basic profile details.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              UIHelper.verticalSpace(14.h),

              // Name Field
              Row(
                children: [
                  Text(
                    'Name',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                  UIHelper.horizontalSpace(2.w),
                  Text(
                    '*',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFFF5252),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(6.h),
              TextField(
                controller: _nameController,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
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
              UIHelper.verticalSpace(14.h),

              // Email Field (Readonly)
              Text(
                'Email',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
              ),
              UIHelper.verticalSpace(6.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 12.h,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF060E18).withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: const Color(0xFF182D42).withValues(alpha: 0.6),
                    width: 1.r,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        viewModel.email,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.lock_outline_rounded,
                      color: Colors.white30,
                      size: 16.sp,
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Text(
                'Email address cannot be changed.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  color: Colors.white38,
                ),
              ),
              UIHelper.verticalSpace(16.h),

              // Save Button
              Align(
                alignment: Alignment.centerRight,
                child: AccountGradientButton(
                  text: 'Save Changes',
                  icon: Icons.check_rounded,
                  onTap: _saveName,
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(16.h),

        // 2. Departments Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFF152A3F), width: 1.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Departments',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        UIHelper.verticalSpace(2.h),
                        Text(
                          'Assign agent to specific teams.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.horizontalSpace(8.w),
                  AccountGradientButton(
                    text: 'Add Department',
                    icon: Icons.add_rounded,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    onTap: () => AddDepartmentDialog.show(context, viewModel),
                  ),
                ],
              ),
              UIHelper.verticalSpace(14.h),

              // Department Items List
              if (viewModel.departments.isEmpty)
                Container(
                  padding: EdgeInsets.symmetric(vertical: 18.h),
                  alignment: Alignment.center,
                  child: Text(
                    'No departments assigned',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      color: Colors.white38,
                    ),
                  ),
                )
              else
                ...viewModel.departments.map((dept) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF060E18),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: const Color(0xFF16293D),
                        width: 1.r,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F1E2E),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF1E3852),
                              width: 0.8.r,
                            ),
                          ),
                          child: Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white70,
                            size: 18.sp,
                          ),
                        ),
                        UIHelper.horizontalSpace(12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dept.name,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13.5.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '${dept.employeeCount} ${dept.employeeCount == 1 ? "Employee" : "Employees"}',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.5.sp,
                                  color: Colors.white.withValues(alpha: 0.55),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.open_in_new_rounded,
                            color: Colors.white54,
                            size: 17.sp,
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Viewing ${dept.name} roster'),
                              ),
                            );
                          },
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.all(6.r),
                        ),
                        UIHelper.horizontalSpace(4.w),
                        IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: const Color(0xFFFF5252),
                            size: 18.sp,
                          ),
                          onPressed: () => _confirmDeleteDepartment(dept),
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.all(6.r),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),

        UIHelper.verticalSpace(16.h),

        // 3. Work Shifts Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFF152A3F), width: 1.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Work Shifts',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              UIHelper.verticalSpace(2.h),
              Text(
                'Active team schedule and roster.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              UIHelper.verticalSpace(14.h),

              ...viewModel.workShifts.map((shift) {
                return Container(
                  margin: EdgeInsets.only(bottom: 10.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF060E18),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF16293D),
                      width: 1.r,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36.r,
                        height: 36.r,
                        decoration: BoxDecoration(
                          color: shift.isOnline
                              ? const Color(0xFF0A263D)
                              : const Color(0xFF0E1A27),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: shift.isOnline
                                ? const Color(0xFF00C7F2).withValues(alpha: 0.4)
                                : const Color(0xFF1D3249),
                            width: 0.8.r,
                          ),
                        ),
                        child: Icon(
                          Icons.access_time_rounded,
                          color: shift.isOnline
                              ? const Color(0xFF00C7F2)
                              : Colors.white54,
                          size: 18.sp,
                        ),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              shift.title,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.5.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            UIHelper.verticalSpace(1.h),
                            Text(
                              shift.timeRange,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.sp,
                                color: Colors.white.withValues(alpha: 0.55),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Online / Scheduled Status Badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: shift.isOnline
                              ? const Color(0xFF082D42)
                              : const Color(0xFF121B26),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: shift.isOnline
                                ? const Color(0xFF00C7F2)
                                : const Color(0xFF243548),
                            width: 0.8.r,
                          ),
                        ),
                        child: Text(
                          shift.isOnline ? 'Online' : 'Scheduled',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5.sp,
                            fontWeight: FontWeight.w600,
                            color: shift.isOnline
                                ? const Color(0xFF00C7F2)
                                : const Color(0xFF8FA5B8),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
