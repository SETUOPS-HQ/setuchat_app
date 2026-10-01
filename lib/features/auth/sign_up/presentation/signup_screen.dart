import 'package:flutter/gestures.dart';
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
import '../view_models/signup_view_model.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SignupViewModel>(
      create: (_) => locator<SignupViewModel>(),
      child: const _SignupViewContent(),
    );
  }
}

class _SignupViewContent extends StatelessWidget {
  const _SignupViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SignupViewModel>();

    return AuthBackground(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(16.h),

            // Top Logo & Brand Tagline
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

            // Header Section
            Text(
              "Create Account",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              "Start replying faster, answering questions automatically, and closing more sales.",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.7),
                height: 1.35,
              ),
            ),

            UIHelper.verticalSpace(22.h),

            // 1. Company/Brand Name Field
            AuthTextField(
              label: "Company/Brand Name",
              hintText: "e.g Acme Store, Apex Outlet",
              controller: viewModel.companyController,
              prefixIcon: Icon(
                Icons.business_outlined,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // 2. Your Full Name Field
            AuthTextField(
              label: "Your Full Name",
              hintText: "e.g Jhon Doe",
              controller: viewModel.nameController,
              prefixIcon: Icon(
                Icons.person_outline_rounded,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // 3. Phone Number Field
            AuthTextField(
              label: "Phone Number",
              hintText: "e.g +880 1712 345678",
              controller: viewModel.phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: Icon(
                Icons.phone_outlined,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // 4. Work Email Field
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

            // 5. Password Field
            AuthTextField(
              label: "Password",
              hintText: "••••••••••••",
              controller: viewModel.passwordController,
              isPassword: true,
              isObscure: !viewModel.isPasswordVisible,
              onToggleVisibility: viewModel.togglePasswordVisibility,
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // 6. Confirm Password Field
            AuthTextField(
              label: "Confirm Password",
              hintText: "••••••••••••",
              controller: viewModel.confirmPasswordController,
              isPassword: true,
              isObscure: !viewModel.isConfirmPasswordVisible,
              onToggleVisibility: viewModel.toggleConfirmPasswordVisibility,
              textInputAction: TextInputAction.done,
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // Sign Up Action Button
            AuthButton(
              text: "Sign Up to SetuChat",
              isLoading: viewModel.isBusy,
              onTap: () async {
                final success = await viewModel.signUp();
                if (success) {
                  NavigationService.navigateToWithObject(
                    Routes.otpScreen,
                    true,
                  );
                }
              },
            ),

            UIHelper.verticalSpace(16.h),

            // Terms & Privacy policy checkbox row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: viewModel.toggleTerms,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 16.r,
                    height: 16.r,
                    decoration: BoxDecoration(
                      color: viewModel.isTermsAgreed
                          ? AppColors.c06DEB7
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(3.r),
                      border: Border.all(
                        color: viewModel.isTermsAgreed
                            ? AppColors.c06DEB7
                            : AppColors.c182A3A,
                        width: 1.2,
                      ),
                    ),
                    child: viewModel.isTermsAgreed
                        ? Icon(Icons.check, size: 12.sp, color: Colors.black)
                        : null,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: "I agree to the ",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                      children: [
                        TextSpan(
                          text: "Terms of services",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Terms of services action
                            },
                        ),
                        const TextSpan(text: " & "),
                        TextSpan(
                          text: "Privacy policy",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Privacy policy action
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(36.h),

            // Already have an account? Log In
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Already have an account? ",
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
                        Routes.signinScreen,
                      );
                    },
                    child: Text(
                      "Log In",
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
