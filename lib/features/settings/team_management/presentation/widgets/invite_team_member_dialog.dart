import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../../account_settings/presentation/widgets/account_gradient_button.dart';
import '../../models/team_member_model.dart';
import '../../view_models/team_management_view_model.dart';

class InviteTeamMemberDialog extends StatefulWidget {
  final TeamManagementViewModel viewModel;

  const InviteTeamMemberDialog({
    super.key,
    required this.viewModel,
  });

  static Future<void> show(
    BuildContext context,
    TeamManagementViewModel viewModel,
  ) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => InviteTeamMemberDialog(viewModel: viewModel),
    );
  }

  @override
  State<InviteTeamMemberDialog> createState() => _InviteTeamMemberDialogState();
}

class _InviteTeamMemberDialogState extends State<InviteTeamMemberDialog> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  late final TextEditingController _passwordController;

  TeamRole _selectedRole = TeamRole.agent;
  late String _selectedDepartment;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController(
      text: widget.viewModel.generateRandomPassword(),
    );
    _selectedDepartment = widget.viewModel.allDepartments.isNotEmpty
        ? widget.viewModel.allDepartments.first.name
        : 'Administration';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _randomizePassword() {
    setState(() {
      _passwordController.text = widget.viewModel.generateRandomPassword();
    });
  }

  void _copyPassword() {
    Clipboard.setData(ClipboardData(text: _passwordController.text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: const Color(0xFF00E5A3),
              size: 16.sp,
            ),
            UIHelper.horizontalSpace(8.w),
            Text(
              'Temporary password copied to clipboard',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();

    if (name.isEmpty) {
      setState(() => _errorMessage = 'Full Name is required');
      return;
    }

    if (email.isEmpty || !email.contains('@')) {
      setState(() => _errorMessage = 'Please enter a valid email address');
      return;
    }

    widget.viewModel.inviteMember(
      name: name,
      email: email,
      role: _selectedRole,
      department: _selectedDepartment,
      temporaryPassword: _passwordController.text,
    );

    Navigator.of(context).pop();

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
                'Invitation sent to $email successfully',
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

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: Container(
        constraints: BoxConstraints(maxHeight: 650.h),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1524),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xFF1B3552),
            width: 1.2.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.7),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header (Icon + Title + Close Button)
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D253E),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.person_add_alt_1_rounded,
                      color: const Color(0xFF00C7F2),
                      size: 20.sp,
                    ),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: Text(
                      'Invite Team Member',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white54,
                      size: 20.sp,
                    ),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),

              UIHelper.verticalSpace(18.h),

              if (_errorMessage != null) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF331414),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: const Color(0xFFFF5252),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        color: const Color(0xFFFF5252),
                        size: 16.sp,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                UIHelper.verticalSpace(14.h),
              ],

              // Full Name *
              Row(
                children: [
                  Text(
                    'Full Name',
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
                  hintText: 'e.g. Sarah Connor',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white24,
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

              UIHelper.verticalSpace(14.h),

              // Email Address *
              Row(
                children: [
                  Text(
                    'Email Address',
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
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  hintText: 'sarah@example.com',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white24,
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

              UIHelper.verticalSpace(14.h),

              // Role & Department Row (Responsive on mobile)
              Row(
                children: [
                  // Role
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Role',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                        UIHelper.verticalSpace(6.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFF060E18),
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: const Color(0xFF182D42),
                              width: 1.r,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<TeamRole>(
                              value: _selectedRole,
                              isExpanded: true,
                              dropdownColor: const Color(0xFF0B1726),
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Colors.white70,
                                size: 20.sp,
                              ),
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.sp,
                                color: Colors.white,
                              ),
                              items: TeamRole.values.map((role) {
                                return DropdownMenuItem(
                                  value: role,
                                  child: Text(role.label),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedRole = val);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.horizontalSpace(12.w),

                  // Department
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Department',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                        UIHelper.verticalSpace(6.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFF060E18),
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: const Color(0xFF182D42),
                              width: 1.r,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedDepartment,
                              isExpanded: true,
                              dropdownColor: const Color(0xFF0B1726),
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Colors.white70,
                                size: 20.sp,
                              ),
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.sp,
                                color: Colors.white,
                              ),
                              items: widget.viewModel.allDepartments.map((dept) {
                                return DropdownMenuItem(
                                  value: dept.name,
                                  child: Text(
                                    dept.name,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedDepartment = val);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(14.h),

              // Temporary Password with Copy and Randomize actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Temporary Password',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _copyPassword,
                        child: Row(
                          children: [
                            Icon(
                              Icons.copy_rounded,
                              color: const Color(0xFF00C7F2),
                              size: 13.sp,
                            ),
                            UIHelper.horizontalSpace(4.w),
                            Text(
                              'Copy',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00C7F2),
                              ),
                            ),
                          ],
                        ),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      GestureDetector(
                        onTap: _randomizePassword,
                        child: Row(
                          children: [
                            Icon(
                              Icons.refresh_rounded,
                              color: const Color(0xFF00E5A3),
                              size: 14.sp,
                            ),
                            UIHelper.horizontalSpace(4.w),
                            Text(
                              'Randomize',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00E5A3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              UIHelper.verticalSpace(6.h),
              TextField(
                controller: _passwordController,
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 1.1,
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

              UIHelper.verticalSpace(22.h),

              // Actions: Cancel & Send Invitation
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF223A54)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 11.h,
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: AccountGradientButton(
                      text: 'Send Invitation',
                      onTap: _submit,
                    ),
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
