import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/sign_in/presentation/signin_screen.dart';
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

    if (!viewModel.isReady) {
      return const SplashScreen();
    }

    return viewModel.isAuthenticated
        ? const HomeScreen()
        : const SigninScreen();
  }
}
