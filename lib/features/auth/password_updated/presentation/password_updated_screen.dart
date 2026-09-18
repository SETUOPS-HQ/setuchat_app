import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../widgets/auth_background.dart';
import '../../widgets/auth_button.dart';
import '../view_models/password_updated_view_model.dart';

class PasswordUpdatedScreen extends StatelessWidget {
  const PasswordUpdatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PasswordUpdatedViewModel>(
      create: (_) => locator<PasswordUpdatedViewModel>(),
      child: const _PasswordUpdatedViewContent(),
    );
  }
}

class _PasswordUpdatedViewContent extends StatelessWidget {
  const _PasswordUpdatedViewContent();

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UIHelper.verticalSpace(16.h),

            // Top Brand Logo & Tagline
            Center(
              child: Column(
                children: [
                  Assets.images.logoWithText.image(
                    width: 105.w,
                    cacheWidth: 350,
                    fit: BoxFit.contain,
                  ),
                  UIHelper.verticalSpace(10.h),
                  Text(
                    "Business grows with better conversations",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Center Success Illustration (glowing shield with padlock)
            Center(
              child: Image.asset(
                Assets.images.success.path,
                width: 200.w,
                height: 200.w,
                cacheWidth: 600,
                fit: BoxFit.contain,
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Title & Subtitle
            Center(
              child: Column(
                children: [
                  Text(
                    "Password Updated!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  UIHelper.verticalSpace(6.h),
                  Text(
                    "Your password has been successfully changed",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Back to Log In Action Button
            AuthButton(
              text: "Back to Log In",
              onTap: () {
                NavigationService.navigateToReplacementUntil(
                  Routes.signinScreen,
                );
              },
            ),

            UIHelper.verticalSpace(24.h),
          ],
        ),
      ),
    );
  }
}
