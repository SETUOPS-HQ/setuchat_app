import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../widgets/auth_background.dart';
import '../../widgets/auth_button.dart';
import '../view_models/otp_view_model.dart';

class OtpScreen extends StatelessWidget {
  final bool isFromSignUp;

  const OtpScreen({super.key, this.isFromSignUp = false});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OtpViewModel>(
      create: (_) => locator<OtpViewModel>(),
      child: _OtpViewContent(isFromSignUp: isFromSignUp),
    );
  }
}

class _OtpViewContent extends StatelessWidget {
  final bool isFromSignUp;

  const _OtpViewContent({this.isFromSignUp = false});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OtpViewModel>();

    // Pinput circular theme matching the exact design
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 48.w,
      textStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 22.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        color: AppColors.c0D1924,
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF1E3A5F),
          width: 1.2,
        ),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.c0D1924,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.c3660ED,
          width: 1.5,
        ),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.c0D1924,
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF2A507E),
          width: 1.2,
        ),
      ),
    );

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

            // Center Illustration (3D glowing mail illustration)
            Center(
              child: Image.asset(
                Assets.images.otp.path,
                width: 170.w,
                height: 170.w,
                cacheWidth: 500,
                fit: BoxFit.contain,
              ),
            ),

            UIHelper.verticalSpace(36.h),

            // Title
            Text(
              "Verify your mail",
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
              isFromSignUp
                  ? "Enter 6-digit verification code to complete sign up."
                  : "Enter 6-digit password reset code.",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.7),
                height: 1.35,
              ),
            ),

            UIHelper.verticalSpace(32.h),

            // 6-Digit Circular Pinput Fields
            Center(
              child: Pinput(
                length: 6,
                controller: viewModel.otpController,
                focusNode: viewModel.otpFocusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                mainAxisAlignment: MainAxisAlignment.center,
                separatorBuilder: (index) => SizedBox(width: 8.w),
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 2.w,
                      height: 20.h,
                      color: AppColors.c06DEB7,
                    ),
                  ],
                ),
                onCompleted: (pin) {
                  viewModel.onOtpChanged(pin);
                },
                onChanged: (pin) {
                  viewModel.onOtpChanged(pin);
                },
              ),
            ),

            UIHelper.verticalSpace(32.h),

            // Didn't receive code? Resend OTP
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Didn’t receive code? ",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      viewModel.resendOtp();
                    },
                    child: Text(
                      "Resend OTP",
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
            ),

            UIHelper.verticalSpace(28.h),

            // Verify OTP Action Button
            AuthButton(
              text: "Verify OTP",
              isLoading: viewModel.isBusy,
              onTap: () async {
                FocusScope.of(context).unfocus();
                final success = await viewModel.verifyOtp();
                if (success) {
                  if (isFromSignUp) {
                    NavigationService.navigateToReplacement(
                      Routes.signinScreen,
                    );
                  } else {
                    NavigationService.navigateTo(
                      Routes.createNewPasswordScreen,
                    );
                  }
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
