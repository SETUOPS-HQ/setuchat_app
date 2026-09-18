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
import '../view_models/create_new_password_view_model.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CreateNewPasswordViewModel>(
      create: (_) => locator<CreateNewPasswordViewModel>(),
      child: const _CreateNewPasswordViewContent(),
    );
  }
}

class _CreateNewPasswordViewContent extends StatelessWidget {
  const _CreateNewPasswordViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CreateNewPasswordViewModel>();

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

            // Center Illustration (3D glowing lock with password badge)
            Center(
              child: Image.asset(
                Assets.images.createNewPass.path,
                width: 170.w,
                height: 170.w,
                cacheWidth: 500,
                fit: BoxFit.contain,
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Title
            Text(
              "Create new password",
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
              "Choose a new password & continue with setuChat.",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.7),
                height: 1.35,
              ),
            ),

            UIHelper.verticalSpace(24.h),

            // 1. New Password Field
            AuthTextField(
              label: "New Password",
              hintText: "••••••••••••",
              controller: viewModel.newPasswordController,
              isPassword: true,
              isObscure: !viewModel.isNewPasswordVisible,
              onToggleVisibility: viewModel.toggleNewPasswordVisibility,
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                color: AppColors.c7C90A2,
                size: 20.sp,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            // 2. Confirm New Password Field
            AuthTextField(
              label: "Confirm New Password",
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

            UIHelper.verticalSpace(28.h),

            // Set New Password Action Button
            AuthButton(
              text: "Set New Password",
              isLoading: viewModel.isBusy,
              onTap: () async {
                FocusScope.of(context).unfocus();
                final success = await viewModel.setNewPassword();
                if (success) {
                  NavigationService.navigateTo(Routes.passwordUpdatedScreen);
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
