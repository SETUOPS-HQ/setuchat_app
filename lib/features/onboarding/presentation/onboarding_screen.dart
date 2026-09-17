import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/onboarding_view_model.dart';
import 'widgets/onboard_bottom_bar.dart';
import 'widgets/onboard_item.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OnboardingViewModel>(
      create: (_) => locator<OnboardingViewModel>(),
      child: const _OnboardingViewContent(),
    );
  }
}

class _OnboardingViewContent extends StatefulWidget {
  const _OnboardingViewContent();

  @override
  State<_OnboardingViewContent> createState() => _OnboardingViewContentState();
}

class _OnboardingViewContentState extends State<_OnboardingViewContent> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(
      AssetImage(Assets.images.onboarding1.path),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      AssetImage(Assets.images.onboarding2.path),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      AssetImage(Assets.images.onboarding3.path),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      AssetImage(Assets.images.logoWithText.path),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      AssetImage(Assets.images.leftGlow.path),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      AssetImage(Assets.images.rightGlow.path),
      context,
      onError: (error, stackTrace) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<OnboardingViewModel>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.scaffoldColor,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldColor,
        body: SafeArea(
          child: Column(
            children: [
              // Top Bar with Skip button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: viewModel.onSkip,
                      child: Text(
                        "Skip",
                        style: TextFontStyle.headline16w500c303030Poppins.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // PageView Area
              Expanded(
                child: PageView.builder(
                  controller: viewModel.pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: viewModel.items.length,
                  onPageChanged: viewModel.onPageChanged,
                  itemBuilder: (context, index) {
                    return OnboardItem(
                      model: viewModel.items[index],
                    );
                  },
                ),
              ),

              // Bottom Indicator and Action Button
              Consumer<OnboardingViewModel>(
                builder: (context, vm, _) {
                  return OnboardBottomBar(viewModel: vm);
                },
              ),

              UIHelper.verticalSpace(12.h),
            ],
          ),
        ),
      ),
    );
  }
}
