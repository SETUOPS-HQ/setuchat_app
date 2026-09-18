import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import '../view_models/signin_view_model.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SigninViewModel>(
      create: (_) => locator<SigninViewModel>(),
      child: const _SigninViewContent(),
    );
  }
}

class _SigninViewContent extends StatelessWidget {
  const _SigninViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SigninViewModel>();

    return AuthBackground(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(16.h),

            // Top Logo & Brand Name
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

            // Welcome Section
            Text(
              "Welcome back",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              "Sign in to manage your customer conversation and grow your sales",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.7),
                height: 1.35,
              ),
            ),

            UIHelper.verticalSpace(22.h),

            // Error Message (if any)
            if (viewModel.hasError) ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: Colors.redAccent.withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  viewModel.errorMessage!,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.redAccent,
                    fontSize: 12.5.sp,
                  ),
                ),
              ),
            ],

            // Work Email Field
            AuthTextField(
              label: "Work Email",
              hintText: "name@company.com",
              controller: viewModel.emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icon(
                Icons.email_outlined,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // Password Field
            AuthTextField(
              label: "Password",
              hintText: "••••••••••••",
              controller: viewModel.passwordController,
              isPassword: true,
              isObscure: !viewModel.isPasswordVisible,
              onToggleVisibility: viewModel.togglePasswordVisibility,
              textInputAction: TextInputAction.done,
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // Sign In Action Button
            AuthButton(
              text: "Sign In to SetuChat",
              isLoading: viewModel.isBusy,
              onTap: () async {
                final success = await viewModel.signIn();
                if (success) {
                  NavigationService.navigateToReplacement(Routes.homeScreen);
                }
              },
            ),

            UIHelper.verticalSpace(16.h),

            // Keep me signed in & Forgot Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: viewModel.toggleRememberMe,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 16.r,
                        height: 16.r,
                        decoration: BoxDecoration(
                          color: viewModel.isRememberMe
                              ? AppColors.c06DEB7
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(3.r),
                          border: Border.all(
                            color: viewModel.isRememberMe
                                ? AppColors.c06DEB7
                                : AppColors.c182A3A,
                            width: 1.2,
                          ),
                        ),
                        child: viewModel.isRememberMe
                            ? Icon(
                                Icons.check,
                                size: 12.sp,
                                color: Colors.black,
                              )
                            : null,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        "Keep me signed in",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    NavigationService.navigateTo(
                      Routes.forgotPasswordScreen,
                    );
                  },
                  child: Text(
                    "Forgot Password",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.c06DEB7,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.c06DEB7,
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(36.h),

            // Don't have an account? Sign Up
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Don’t have an account? ",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      NavigationService.navigateToReplacement(
                        Routes.signupScreen,
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(20.h),
          ],
        ),
      ),
    );
  }
}
