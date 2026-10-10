import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/account_settings_view_model.dart';

class AccountHeroHeader extends StatelessWidget {
  final AccountSettingsViewModel viewModel;
  final VoidCallback? onBack;

  const AccountHeroHeader({
    super.key,
    required this.viewModel,
    this.onBack,
  });

  void _showAvatarOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 28.h),
        decoration: BoxDecoration(
          color: const Color(0xFF091422),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          border: Border.all(color: const Color(0xFF1B324B), width: 1.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              'Profile Photo',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Camera opening...')),
                );
              },
              borderRadius: BorderRadius.circular(10.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 11.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: const Color(0xFF0C8DF8),
                      size: 22.sp,
                    ),
                    UIHelper.horizontalSpace(12.w),
                    Text(
                      'Take Photo',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            UIHelper.verticalSpace(4.h),
            InkWell(
              onTap: () {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gallery opening...')),
                );
              },
              borderRadius: BorderRadius.circular(10.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 11.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.photo_library_outlined,
                      color: const Color(0xFF00C7F2),
                      size: 22.sp,
                    ),
                    UIHelper.horizontalSpace(12.w),
                    Text(
                      'Choose from Gallery',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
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

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Top Bar: Back Button + Title
        Row(
          children: [
            IconButton(
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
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
              child: Text(
                'Account Settings',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),

        UIHelper.verticalSpace(18.h),

        // 2. Profile Avatar & User Info Row (Matching Web Screenshot)
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color(0xFF152A3F),
              width: 1.r,
            ),
          ),
          child: Row(
            children: [
              // Avatar with '+' button
              GestureDetector(
                onTap: () => _showAvatarOptions(context),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 58.r,
                      height: 58.r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1A29),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF223E5E),
                          width: 1.5.r,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        viewModel.avatarLetter,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -2.r,
                      right: -2.r,
                      child: Container(
                        width: 22.r,
                        height: 22.r,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0C8DF8),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF091422),
                            width: 2.r,
                          ),
                        ),
                        child: Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.horizontalSpace(14.w),

              // Info: Name + ADMIN badge side-by-side, then Email
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + Admin Pill
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            viewModel.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF132233),
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(
                              color: const Color(0xFF1E3752),
                              width: 0.8.r,
                            ),
                          ),
                          child: Text(
                            viewModel.role,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF90A8C0),
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(3.h),

                    // Email
                    Text(
                      viewModel.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
