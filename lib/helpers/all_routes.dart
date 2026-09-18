// ignore_for_file: unused_element

import 'package:flutter/cupertino.dart';
import 'package:setuchat/features/auth/create_new_password/presentation/create_new_password_screen.dart';
import 'package:setuchat/features/auth/forgot_password/presentation/forgot_password_screen.dart';
import 'package:setuchat/features/auth/otp/presentation/otp_screen.dart';
import 'package:setuchat/features/auth/password_updated/presentation/password_updated_screen.dart';
import 'package:setuchat/features/auth/sign_in/presentation/signin_screen.dart';
import 'package:setuchat/features/auth/sign_up/presentation/signup_screen.dart';
import 'package:setuchat/features/navigation_screen.dart';
import 'package:setuchat/features/splash/presentation/splash_screen.dart';
import 'package:setuchat/home_screen.dart';
import 'package:setuchat/onboarding/onboarding_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;
  static const String splashScreen = '/splash_screen';
  static const String signinScreen = '/signin_screen';
  static const String signupScreen = '/signup_screen';
  static const String forgotPasswordScreen = '/forgot_password_screen';
  static const String otpScreen = '/otp_screen';
  static const String createNewPasswordScreen = '/create_new_password_screen';
  static const String passwordUpdatedScreen = '/password_updated_screen';
  static const String navigationScreen = '/navigation_screen';
  static const String homeScreen = '/home_screen';
  static const String onboardingScreen = '/onboarding_screen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashScreen:
        return _FadedTransitionRoute(
          widget: const SplashScreen(),
          settings: settings,
        );

      case Routes.navigationScreen:
        return _FadedTransitionRoute(
          widget: const NavigationScreen(),
          settings: settings,
        );

      case Routes.signinScreen:
        return _FadedTransitionRoute(
          widget: const SigninScreen(),
          settings: settings,
        );

      case Routes.signupScreen:
        return _FadedTransitionRoute(
          widget: const SignupScreen(),
          settings: settings,
        );

      case Routes.forgotPasswordScreen:
        return _FadedTransitionRoute(
          widget: const ForgotPasswordScreen(),
          settings: settings,
        );

      case Routes.otpScreen:
        return _FadedTransitionRoute(
          widget: const OtpScreen(),
          settings: settings,
        );

      case Routes.createNewPasswordScreen:
        return _FadedTransitionRoute(
          widget: const CreateNewPasswordScreen(),
          settings: settings,
        );

      case Routes.passwordUpdatedScreen:
        return _FadedTransitionRoute(
          widget: const PasswordUpdatedScreen(),
          settings: settings,
        );

      case Routes.homeScreen:
        return _FadedTransitionRoute(
          widget: const HomeScreen(),
          settings: settings,
        );

      case Routes.onboardingScreen:
        return _FadedTransitionRoute(
          widget: const OnboardingScreen(),
          settings: settings,
        );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 180),
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              final fadeIn = CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutQuad,
                reverseCurve: Curves.easeOutQuad,
              );
              final fadeOut = CurvedAnimation(
                parent: secondaryAnimation,
                curve: Curves.easeOutQuad,
                reverseCurve: Curves.easeOutQuad,
              );

              return FadeTransition(
                opacity: fadeIn,
                child: FadeTransition(
                  opacity: Tween<double>(begin: 1.0, end: 0.0).animate(fadeOut),
                  child: child,
                ),
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
