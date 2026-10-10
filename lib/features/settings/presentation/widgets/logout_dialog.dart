import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/settings_view_model.dart';

class LogoutDialog extends StatelessWidget {
  final SettingsViewModel viewModel;

  const LogoutDialog({super.key, required this.viewModel});

  static Future<void> show(BuildContext context, SettingsViewModel viewModel) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.70),
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: LogoutDialog(viewModel: viewModel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF0F1B28),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: const BorderSide(color: Color(0xFF1E354F), width: 1),
      ),
      titlePadding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      contentPadding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
      actionsPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      title: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: const Color(0xFFFFA726).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.logout_rounded,
              color: const Color(0xFFFFA726),
              size: 20.sp,
            ),
          ),
          UIHelper.horizontalSpace(10.w),
          Text(
            'Log Out',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
      content: Text(
        'Are you sure you want to log out of your current session on this device?',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.5.sp,
          color: Colors.white.withValues(alpha: 0.75),
          height: 1.4,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              color: Colors.white54,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            viewModel.logout();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: const Color(0xFF0C243B),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
                ),
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                duration: const Duration(seconds: 2),
                content: Text(
                  'Signed out successfully.',
                  style: TextStyle(fontFamily: 'Poppins', fontSize: 12.sp),
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFA726),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          ),
          child: Text(
            'Log Out',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF08121D),
            ),
          ),
        ),
      ],
    );
  }
}
