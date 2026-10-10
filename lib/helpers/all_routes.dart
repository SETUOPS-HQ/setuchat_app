// ignore_for_file: unused_element

import 'package:flutter/cupertino.dart';
import 'package:setuchat/features/ai_agent/presentation/ai_agent_screen.dart';
import 'package:setuchat/features/ai_agent/presentation/test_simulator_screen.dart';
import 'package:setuchat/features/auth/create_new_password/presentation/create_new_password_screen.dart';
import 'package:setuchat/features/auth/forgot_password/presentation/forgot_password_screen.dart';
import 'package:setuchat/features/auth/otp/presentation/otp_screen.dart';
import 'package:setuchat/features/auth/password_updated/presentation/password_updated_screen.dart';
import 'package:setuchat/features/auth/sign_in/presentation/signin_screen.dart';
import 'package:setuchat/features/auth/sign_up/presentation/signup_screen.dart';
import 'package:setuchat/features/chat/models/chat_message_model.dart';
import 'package:setuchat/features/chat/presentation/chat_screen.dart';
import 'package:setuchat/features/manage/customers/models/customer_model.dart';
import 'package:setuchat/features/manage/customers/presentation/customer_profile_screen.dart';
import 'package:setuchat/features/manage/customers/presentation/customers_screen.dart';
import 'package:setuchat/features/manage/orders/presentation/orders_screen.dart';
import 'package:setuchat/features/manage/products/presentation/products_screen.dart';
import 'package:setuchat/features/manage/saved_replies/presentation/saved_replies_screen.dart';
import 'package:setuchat/features/navigation_screen.dart';
import 'package:setuchat/features/notification/presentation/notification_screen.dart';
import 'package:setuchat/features/settings/account_settings/presentation/account_settings_screen.dart';
import 'package:setuchat/features/settings/automation_workflows/presentation/automation_workflows_screen.dart';
import 'package:setuchat/features/settings/channel_integrations/presentation/channel_integrations_screen.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/presentation/ecommerce_integrations_screen.dart';
import 'package:setuchat/features/settings/courier_integrations/presentation/courier_integrations_screen.dart';
import 'package:setuchat/features/settings/billing_payments/presentation/billing_payments_screen.dart';
import 'package:setuchat/features/settings/general_preferences/presentation/general_preferences_screen.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/team_management/presentation/team_management_screen.dart';
import 'package:setuchat/features/settings/help_center/presentation/help_center_screen.dart';
import 'package:setuchat/features/settings/privacy_policy/presentation/privacy_policy_screen.dart';
import 'package:setuchat/features/settings/terms_conditions/presentation/terms_conditions_screen.dart';
import 'package:setuchat/features/splash/presentation/splash_screen.dart';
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
  static const String notificationScreen = '/notification_screen';
  static const String chatScreen = '/chat_screen';
  static const String aiAgentScreen = '/ai_agent_screen';
  static const String testSimulatorScreen = '/test_simulator_screen';
  static const String ordersScreen = '/orders_screen';
  static const String productsScreen = '/products_screen';
  static const String customersScreen = '/customers_screen';
  static const String customerProfileScreen = '/customer_profile_screen';
  static const String savedRepliesScreen = '/saved_replies_screen';
  static const String inboxScreen = '/inbox_screen';
  static const String settingsScreen = '/settings_screen';
  static const String accountSettingsScreen = '/account_settings_screen';
  static const String teamManagementScreen = '/team_management_screen';
  static const String billingPaymentsScreen = '/billing_payments_screen';
  static const String generalPreferencesScreen = '/general_preferences_screen';
  static const String automationWorkflowsScreen = '/automation_workflows_screen';
  static const String channelIntegrationsScreen = '/channel_integrations_screen';
  static const String ecommerceIntegrationsScreen = '/ecommerce_integrations_screen';
  static const String courierIntegrationsScreen = '/courier_integrations_screen';
  static const String helpCenterScreen = '/help_center_screen';
  static const String privacyPolicyScreen = '/privacy_policy_screen';
  static const String termsConditionsScreen = '/terms_conditions_screen';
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
        final initialIndex =
            settings.arguments is int ? settings.arguments as int : 0;
        return _FadedTransitionRoute(
          widget: NavigationScreen(initialIndex: initialIndex),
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
        final isFromSignUp = settings.arguments is bool
            ? settings.arguments as bool
            : (settings.arguments is Map
                ? (settings.arguments as Map)['isFromSignUp'] == true
                : false);
        return CupertinoPageRoute(
          builder: (context) => OtpScreen(isFromSignUp: isFromSignUp),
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
          widget: const NavigationScreen(initialIndex: 0),
          settings: settings,
        );

      case Routes.onboardingScreen:
        return _FadedTransitionRoute(
          widget: const OnboardingScreen(),
          settings: settings,
        );

      case Routes.notificationScreen:
        return CupertinoPageRoute(
          builder: (context) => const NotificationScreen(),
          settings: settings,
        );

      case Routes.chatScreen:
        final profile = settings.arguments is CustomerChatProfile
            ? settings.arguments as CustomerChatProfile
            : null;
        return CupertinoPageRoute(
          builder: (context) => ChatScreen(profile: profile),
          settings: settings,
        );

      case Routes.aiAgentScreen:
        return _FadedTransitionRoute(
          widget: const AiAgentScreen(showBackButton: true),
          settings: settings,
        );

      case Routes.testSimulatorScreen:
        return CupertinoPageRoute(
          builder: (context) => const TestSimulatorScreen(),
          settings: settings,
        );

      case Routes.ordersScreen:
        return SmoothSlidePageRoute(
          child: const OrdersScreen(),
          settings: settings,
        );

      case Routes.productsScreen:
        return SmoothSlidePageRoute(
          child: const ProductsScreen(),
          settings: settings,
        );

      case Routes.customersScreen:
        return SmoothSlidePageRoute(
          child: const CustomersScreen(),
          settings: settings,
        );

      case Routes.customerProfileScreen:
        final customer = settings.arguments as CustomerModel?;
        return SmoothSlidePageRoute(
          child: CustomerProfileScreen(customer: customer),
          settings: settings,
        );

      case Routes.savedRepliesScreen:
        return SmoothSlidePageRoute(
          child: const SavedRepliesScreen(),
          settings: settings,
        );

      case Routes.inboxScreen:
        return _FadedTransitionRoute(
          widget: const NavigationScreen(initialIndex: 2),
          settings: settings,
        );

      case Routes.settingsScreen:
        return SmoothSlidePageRoute(
          child: const SettingsScreen(),
          settings: settings,
        );

      case Routes.accountSettingsScreen:
        return SmoothSlidePageRoute(
          child: const AccountSettingsScreen(),
          settings: settings,
        );

      case Routes.teamManagementScreen:
        return SmoothSlidePageRoute(
          child: const TeamManagementScreen(),
          settings: settings,
        );

      case Routes.billingPaymentsScreen:
        return SmoothSlidePageRoute(
          child: const BillingPaymentsScreen(),
          settings: settings,
        );

      case Routes.generalPreferencesScreen:
        return SmoothSlidePageRoute(
          child: const GeneralPreferencesScreen(),
          settings: settings,
        );

      case Routes.automationWorkflowsScreen:
        return SmoothSlidePageRoute(
          child: const AutomationWorkflowsScreen(),
          settings: settings,
        );

      case Routes.channelIntegrationsScreen:
        return SmoothSlidePageRoute(
          child: const ChannelIntegrationsScreen(),
          settings: settings,
        );

      case Routes.ecommerceIntegrationsScreen:
        return SmoothSlidePageRoute(
          child: const EcommerceIntegrationsScreen(),
          settings: settings,
        );

      case Routes.courierIntegrationsScreen:
        return SmoothSlidePageRoute(
          child: const CourierIntegrationsScreen(),
          settings: settings,
        );

      case Routes.helpCenterScreen:
        return SmoothSlidePageRoute(
          child: const HelpCenterScreen(),
          settings: settings,
        );

      case Routes.privacyPolicyScreen:
        return SmoothSlidePageRoute(
          child: const PrivacyPolicyScreen(),
          settings: settings,
        );

      case Routes.termsConditionsScreen:
        return SmoothSlidePageRoute(
          child: const TermsConditionsScreen(),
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

class SmoothSlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget child;

  SmoothSlidePageRoute({
    required this.child,
    super.settings,
    Duration duration = const Duration(milliseconds: 260),
    Duration reverseDuration = const Duration(milliseconds: 240),
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: reverseDuration,
          pageBuilder: (context, animation, secondaryAnimation) => child,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedIn = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );

            final slideIn = Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(curvedIn);

            final fadeIn = Tween<double>(
              begin: 0.90,
              end: 1.0,
            ).animate(curvedIn);

            final secondaryCurved = CurvedAnimation(
              parent: secondaryAnimation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );

            final secondarySlide = Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(-0.20, 0.0),
            ).animate(secondaryCurved);

            return SlideTransition(
              position: secondarySlide,
              child: SlideTransition(
                position: slideIn,
                child: FadeTransition(
                  opacity: fadeIn,
                  child: child,
                ),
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
