import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.90,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();
  }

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
      ResizeImage(
        AssetImage(Assets.images.logoWithText.path),
        width: 350,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      ResizeImage(
        AssetImage(Assets.images.leftGlow.path),
        width: 600,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      ResizeImage(
        AssetImage(Assets.images.rightGlow.path),
        width: 550,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      const ResizeImage(
        AssetImage('assets/images/reset_pass.png'),
        width: 500,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      const ResizeImage(
        AssetImage('assets/images/otp.png'),
        width: 500,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      ResizeImage(
        AssetImage(Assets.images.createNewPass.path),
        width: 500,
      ),
      context,
      onError: (error, stackTrace) {},
    );
    precacheImage(
      ResizeImage(
        AssetImage(Assets.images.success.path),
        width: 600,
      ),
      context,
      onError: (error, stackTrace) {},
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.scaffoldColor,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldColor,
        body: SizedBox.expand(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Assets.images.logoGlosy.image(
                      width: 750.w,
                      height: 750.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
