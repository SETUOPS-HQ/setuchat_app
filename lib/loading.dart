import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/splash/view_models/splash_view_model.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'home_screen.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashViewModel>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SplashViewModel>();

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      child: !viewModel.isReady
          ? const SplashScreen(key: ValueKey('splash_screen'))
          : (viewModel.isAuthenticated
              ? const HomeScreen(key: ValueKey('home_screen'))
              : const OnboardingScreen(key: ValueKey('onboarding_screen'))),
    );
  }
}
