import 'package:flutter/material.dart';

final class NavigationService {
  static final NavigationService _navigationService =
      NavigationService._internal();
  NavigationService._internal();
  static NavigationService get instance => _navigationService;

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<dynamic> navigateTo(String routeName) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.pushNamed(routeName);
  }

  static Future<dynamic> navigateToReplacement(String routeName) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.pushReplacementNamed(routeName);
  }

  static Future<dynamic> popAndReplace(String routeName) async {
    FocusManager.instance.primaryFocus?.unfocus();
    return await navigatorKey.currentState!.popAndPushNamed(routeName);
  }

  static Future<dynamic> navigateToReplacementUntil(
    String routeName, {
    Object? arguments,
  }) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (Route<dynamic> route) => false,
      arguments: arguments,
    );
  }

  static Future<dynamic> navigateToWithArgs(
    String routeName,
    Map<String, dynamic>? map,
  ) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.pushNamed(routeName, arguments: map);
  }

  static Future<dynamic> popAndReplaceWihArgs(
    String routeName,
    Map<String, dynamic>? map,
  ) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.popAndPushNamed(routeName, arguments: map);
  }

  static Future<dynamic> navigateToWithObject(
    String routeName,
    Object? obj,
  ) {
    FocusManager.instance.primaryFocus?.unfocus();
    return navigatorKey.currentState!.pushNamed(routeName, arguments: obj);
  }

  static void get goBack {
    FocusManager.instance.primaryFocus?.unfocus();
    navigatorKey.currentState!.pop();
  }

  static bool get goBeBack => navigatorKey.currentState!.canPop();

  static BuildContext get context => navigatorKey.currentContext!;
}
