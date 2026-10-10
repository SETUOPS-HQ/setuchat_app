import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/account_settings_view_model.dart';
import 'account_gradient_button.dart';

class SecurityTabView extends StatefulWidget {
  final AccountSettingsViewModel viewModel;

  const SecurityTabView({
    super.key,
    required this.viewModel,
  });

  @override
  State<SecurityTabView> createState() => _SecurityTabViewState();
}

class _SecurityTabViewState extends State<SecurityTabView> {
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _errorMessage;
  bool _isLoading = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _updatePassword() {
    setState(() {
      _errorMessage = null;
    });

    final current = _currentPasswordController.text;
    final newPass = _newPasswordController.text;
    final confirm = _confirmPasswordController.text;

    final validationError = widget.viewModel.validateAndUpdatePassword(
      currentPassword: current,
      newPassword: newPass,
      confirmPassword: confirm,
    );

    if (validationError != null) {
      setState(() => _errorMessage = validationError);
      return;
    }

    setState(() => _isLoading = true);

    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();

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
                  'Password updated successfully!',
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
    });
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool obscureText,
    required VoidCallback onToggleObscure,
    required String hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white70,
          ),
        ),
        UIHelper.verticalSpace(6.h),
        TextField(
          controller: controller,
          obscureText: obscureText,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.sp,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            hintText: hintText,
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
            suffixIcon: IconButton(
              icon: Icon(
                obscureText
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.white54,
                size: 20.sp,
              ),
              onPressed: onToggleObscure,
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = widget.viewModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Password Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFF152A3F), width: 1.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Password & Security',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              UIHelper.verticalSpace(2.h),
              Text(
                'Ensure your account uses a strong password.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              UIHelper.verticalSpace(18.h),

              if (_errorMessage != null) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF331414),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: const Color(0xFFFF5252), width: 0.8),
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

              // Current Password
              _buildPasswordField(
                label: 'Current Password',
                controller: _currentPasswordController,
                obscureText: viewModel.obscureCurrentPassword,
                onToggleObscure: viewModel.toggleObscureCurrentPassword,
                hintText: 'Enter current password',
              ),
              UIHelper.verticalSpace(14.h),

              // New Password
              _buildPasswordField(
                label: 'New Password',
                controller: _newPasswordController,
                obscureText: viewModel.obscureNewPassword,
                onToggleObscure: viewModel.toggleObscureNewPassword,
                hintText: 'Enter new password (min. 8 characters)',
              ),
              UIHelper.verticalSpace(14.h),

              // Confirm Password
              _buildPasswordField(
                label: 'Confirm Password',
                controller: _confirmPasswordController,
                obscureText: viewModel.obscureConfirmPassword,
                onToggleObscure: viewModel.toggleObscureConfirmPassword,
                hintText: 'Re-enter new password',
              ),
              UIHelper.verticalSpace(22.h),

              // Update Password Button
              AccountGradientButton(
                text: 'Update Password',
                width: double.infinity,
                height: 46.h,
                isLoading: _isLoading,
                onTap: _updatePassword,
              ),
            ],
          ),
        ),

        UIHelper.verticalSpace(16.h),

        // 2. Extra Security Card: 2FA & Active Sessions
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
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          color: const Color(0xFF00E5A3),
                          size: 20.sp,
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: Text(
                            'Two-Factor Authentication',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.horizontalSpace(8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00E5A3).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: const Color(0xFF00E5A3).withValues(alpha: 0.4),
                        width: 0.8.r,
                      ),
                    ),
                    child: Text(
                      'Enabled',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00E5A3),
                      ),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(6.h),
              Text(
                'Protect your Setu workspace with an additional OTP layer upon sign in.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  color: Colors.white.withValues(alpha: 0.55),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
