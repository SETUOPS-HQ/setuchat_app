import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../widgets/auth_background.dart';
import '../../widgets/auth_button.dart';
import '../../widgets/auth_text_field.dart';
import '../view_models/forgot_password_view_model.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ForgotPasswordViewModel>(
      create: (_) => locator<ForgotPasswordViewModel>(),
      child: const _ForgotPasswordViewContent(),
    );
  }
}

class _ForgotPasswordViewContent extends StatelessWidget {
  const _ForgotPasswordViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ForgotPasswordViewModel>();

    return AuthBackground(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Navigation / Back Button
            GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                NavigationService.goBack;
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 40.w,
                height: 40.h,
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(
                  Assets.icons.arrowLeft,
                  width: 22.w,
                  height: 22.h,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // Center Illustration (glowing lock - reliably rendered)
            Center(
              child: Image.asset(
                'assets/images/reset_pass.png',
                width: 170.w,
                height: 170.w,
                cacheWidth: 500,
                fit: BoxFit.contain,
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Title
            Text(
              "Reset your password",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),

            UIHelper.verticalSpace(6.h),

            // Subtitle
            Text(
              "Enter your email to receive a 6-digit password reset code.",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.7),
                height: 1.35,
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // Your Account Email Field with Company Icon
            AuthTextField(
              label: "Your Account Email",
              hintText: "name@company.com",
              controller: viewModel.emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              prefixIcon: Icon(
                Icons.business_outlined,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // Send 6-Digit Reset Code Action Button
            AuthButton(
              text: "Send 6-Digit Reset Code",
              isLoading: viewModel.isBusy,
              onTap: () async {
                FocusScope.of(context).unfocus();
                final success = await viewModel.sendResetCode();
                if (success) {
                  NavigationService.navigateTo(Routes.otpScreen);
                }
              },
            ),

            UIHelper.verticalSpace(24.h),
          ],
        ),
      ),
    );
  }
}
