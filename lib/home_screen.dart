import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants/text_font_style.dart';
import 'features/auth/sign_in/repositories/auth_repository.dart';
import 'gen/colors.gen.dart';
import 'helpers/all_routes.dart';
import 'helpers/di.dart';
import 'helpers/navigation_service.dart';
import 'helpers/toast.dart';
import 'helpers/ui_helpers.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = locator<AuthRepository>();
    final token = authRepository.getAccessToken() ?? '';
    final userId = authRepository.getUserId() ?? 'N/A';

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'setuchat',
              style: TextFontStyle.headline16w600c303030Inter.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.allPrimaryColor,
              ),
            ),
            Text(
              'MVVM Starter Template',
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: Icon(
              Icons.logout_rounded,
              color: Colors.red.shade400,
              size: 22.sp,
            ),
            onPressed: () => _handleLogout(context, authRepository),
          ),
          UIHelper.horizontalSpace(8.w),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Gradient Banner
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.allPrimaryColor,
                      const Color(0xFF4F46E5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.allPrimaryColor.withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.rocket_launch_rounded,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ),
                        UIHelper.horizontalSpace(12.w),
                        Expanded(
                          child: Text(
                            'Starter Template Ready',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      'A clean, modular, and production-ready Flutter MVVM foundation. Ready for building any new application with complete separation of concerns.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12.sp,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(20.h),

              // Session Information Card
              Text(
                'Active Session',
                style: TextFontStyle.headline14w500c303030Inter.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _sessionRow(
                      icon: Icons.check_circle_outline,
                      iconColor: Colors.green,
                      label: 'Auth State',
                      value: 'Authenticated',
                    ),
                    Divider(height: 20.h, color: Colors.grey.shade100),
                    _sessionRow(
                      icon: Icons.person_outline,
                      iconColor: Colors.blue,
                      label: 'User ID',
                      value: userId,
                    ),
                    Divider(height: 20.h, color: Colors.grey.shade100),
                    _sessionRow(
                      icon: Icons.key_outlined,
                      iconColor: Colors.orange,
                      label: 'Access Token',
                      value: token.isNotEmpty
                          ? '${token.substring(0, token.length > 20 ? 20 : token.length)}...'
                          : 'None',
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(20.h),

              // Architectural Modules
              Text(
                'Architecture Layers',
                style: TextFontStyle.headline14w500c303030Inter.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              _layerCard(
                icon: Icons.layers_outlined,
                color: const Color(0xFF6366F1),
                title: 'Presentation Layer (MVVM)',
                description:
                    'Views observe state reactively using Provider. ViewModels inherit BaseViewModel (idle, busy, error, success).',
              ),
              UIHelper.verticalSpace(10.h),
              _layerCard(
                icon: Icons.storage_outlined,
                color: const Color(0xFF10B981),
                title: 'Data & Repository Layer',
                description:
                    'Repositories coordinate Remote and Local DataSources, abstracting I/O and returning pure models.',
              ),
              UIHelper.verticalSpace(10.h),
              _layerCard(
                icon: Icons.cloud_sync_outlined,
                color: const Color(0xFF3B82F6),
                title: 'Network & API Client',
                description:
                    'Dio singleton wrapped by abstract ApiClient with automatic Bearer Token interceptor and ErrorHandler.',
              ),
              UIHelper.verticalSpace(10.h),
              _layerCard(
                icon: Icons.shield_outlined,
                color: const Color(0xFFF59E0B),
                title: 'Local Persistence',
                description:
                    'GetStorage encapsulated behind LocalDataSource interfaces to prevent leaky abstractions.',
              ),

              UIHelper.verticalSpace(24.h),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _sessionRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 18.sp),
        UIHelper.horizontalSpace(10.w),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: AppColors.c303030,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  static Widget _layerCard({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: color, size: 20.sp),
          ),
          UIHelper.horizontalSpace(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.c303030,
                  ),
                ),
                UIHelper.verticalSpace(4.h),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.grey.shade600,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleLogout(BuildContext context, AuthRepository authRepository) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await authRepository.logout();
              ToastUtil.showSuccessMessage('Logged out successfully');
              NavigationService.navigateToReplacement(Routes.signinScreen);
            },
            child: Text(
              'Sign Out',
              style: TextStyle(color: Colors.red.shade600),
            ),
          ),
        ],
      ),
    );
  }
}
