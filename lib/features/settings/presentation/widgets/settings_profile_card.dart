import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/settings_view_model.dart';

class SettingsProfileCard extends StatelessWidget {
  final SettingsViewModel viewModel;
  final VoidCallback? onTap;

  const SettingsProfileCard({
    super.key,
    required this.viewModel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0B2138),
            Color(0xFF081422),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF1A3F64),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0091FF).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Avatar Circle
          Container(
            width: 52.r,
            height: 52.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0C8DF8),
                  Color(0xFF005EC4),
                ],
              ),
              border: Border.all(
                color: const Color(0xFF00C7F2),
                width: 1.4.r,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C7F2).withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              'FH',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),

          UIHelper.horizontalSpace(14.w),

          // 2. User & Workspace Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        viewModel.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15.5.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 7.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A2E22),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: const Color(0xFF15563D),
                          width: 0.8.r,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_rounded,
                            size: 10.sp,
                            color: const Color(0xFF00E5A3),
                          ),
                          UIHelper.horizontalSpace(3.w),
                          Text(
                            viewModel.planTier,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9.5.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF00E5A3),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(3.h),
                Text(
                  viewModel.userEmail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                ),
                UIHelper.verticalSpace(2.h),
                Text(
                  '${viewModel.workspaceName} • ${viewModel.userRole}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    color: const Color(0xFF00C7F2).withValues(alpha: 0.85),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
