import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/settings_view_model.dart';

class DeleteAccountDialog extends StatelessWidget {
  final SettingsViewModel viewModel;

  const DeleteAccountDialog({super.key, required this.viewModel});

  static Future<void> show(BuildContext context, SettingsViewModel viewModel) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.70),
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: DeleteAccountDialog(viewModel: viewModel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF0F1B28),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: const BorderSide(color: Color(0xFF381216), width: 1),
      ),
      titlePadding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      contentPadding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
      actionsPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      title: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: const Color(0xFFFF5252).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: const Color(0xFFFF5252),
              size: 20.sp,
            ),
          ),
          UIHelper.horizontalSpace(10.w),
          Text(
            'Delete Account',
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
        'This action is irreversible. All your workspace data, conversation logs, customer profiles, and integrations will be permanently deleted.',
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
            viewModel.deleteAccount();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: const Color(0xFF381216),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  side: const BorderSide(color: Color(0xFFFF5252), width: 0.8),
                ),
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                duration: const Duration(seconds: 2),
                content: Text(
                  'Account deletion request submitted.',
                  style: TextStyle(fontFamily: 'Poppins', fontSize: 12.sp),
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF5252),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          ),
          child: Text(
            'Delete Forever',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
