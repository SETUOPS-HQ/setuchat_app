import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../common/a_g_container.dart';
import '../../../../common/custom_button.dart';
import '../../../../common/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../repositories/auth_repository.dart';
import '../view_models/signin_view_model.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SigninViewModel>(
      create: (_) => SigninViewModel(authRepository: locator<AuthRepository>()),
      child: const _SigninViewContent(),
    );
  }
}

class _SigninViewContent extends StatelessWidget {
  const _SigninViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SigninViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(20.h),
              Text(
                "Welcome Back!",
                style: TextFontStyle.headline24w700c303030Inter,
              ),
              UIHelper.verticalSpace(8.h),
              Text(
                "Sign in to continue to your account",
                style: TextFontStyle.headline14w500c303030Inter,
              ),
              UIHelper.verticalSpace(32.h),

              if (viewModel.hasError) ...[
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    viewModel.errorMessage!,
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                UIHelper.verticalSpace(16.h),
              ],

              Text(
                "Email Address",
                style: TextFontStyle.headline14w500c303030Inter.copyWith(
                  color: AppColors.c303030,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: viewModel.emailController,
                hintText: "Enter your email",
                inputType: TextInputType.emailAddress,
                prefixIcon: Icon(
                  Icons.email_outlined,
                  color: AppColors.cADADAD,
                  size: 20.sp,
                ),
              ),
              UIHelper.verticalSpace(20.h),

              Text(
                "Password",
                style: TextFontStyle.headline14w500c303030Inter.copyWith(
                  color: AppColors.c303030,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: viewModel.passwordController,
                hintText: "Enter your password",
                isObscure: !viewModel.isPasswordVisible,
                prefixIcon: Icon(
                  Icons.lock_outline,
                  color: AppColors.cADADAD,
                  size: 20.sp,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    viewModel.isPasswordVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: AppColors.cADADAD,
                    size: 20.sp,
                  ),
                  onPressed: viewModel.togglePasswordVisibility,
                ),
              ),
              UIHelper.verticalSpace(24.h),

              CustomButton(
                width: double.infinity,
                height: 48.h,
                borderRadius: 14.r,
                bgColor: AppColors.allPrimaryColor,
                btnName: viewModel.isBusy ? "Signing in..." : "Sign In",
                textStyle: TextFontStyle.headline16w600c303030Inter.copyWith(
                  color: Colors.white,
                ),
                onTap: viewModel.isBusy
                    ? null
                    : () async {
                        final success = await viewModel.signIn();
                        if (success) {
                          NavigationService.navigateToReplacement(
                            Routes.homeScreen,
                          );
                        }
                      },
              ),
              UIHelper.verticalSpace(24.h),

              Center(
                child: Text(
                  "Or continue with",
                  style: TextFontStyle.headline14w500c303030Inter,
                ),
              ),
              UIHelper.verticalSpace(16.h),

              const AGContainer(),
            ],
          ),
        ),
      ),
    );
  }
}
