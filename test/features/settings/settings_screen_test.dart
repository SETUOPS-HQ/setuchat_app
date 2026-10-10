import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/navigation_screen.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/presentation/widgets/delete_account_dialog.dart';
import 'package:setuchat/features/settings/presentation/widgets/logout_dialog.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: SettingsScreen(),
        );
      },
    );
  }

  testWidgets('SettingsScreen renders all required options, profile, and legal items',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header Checks
    expect(find.text('Settings'), findsOneWidget);
    expect(
      find.text('Workspace configurations, preferences & integrations'),
      findsOneWidget,
    );

    // 2. Profile Summary Card Checks
    expect(find.text('Faiaz Hasan'), findsOneWidget);
    expect(find.text('faiaz@setuops.com'), findsOneWidget);
    expect(find.text('Setu Business Hub • Super Admin'), findsOneWidget);
    expect(find.text('Pro Plan'), findsWidgets);

    // 3. All 10 Required Options Checks
    expect(find.text('Account Settings'), findsOneWidget);
    expect(find.text('Team Management'), findsOneWidget);
    expect(find.text('Billing & Payments'), findsOneWidget);
    expect(find.text('General Preferences'), findsOneWidget);
    expect(find.text('Automation & Workflows'), findsOneWidget);
    expect(find.text('Channel Integrations'), findsOneWidget);
    expect(find.text('E-commerce Integrations'), findsOneWidget);
    expect(find.text('Courier Integrations'), findsOneWidget);

    // Scroll down to check remaining items
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('Log Out'), findsOneWidget);
    expect(find.text('Delete Account'), findsOneWidget);

    // 4. Additional Required Items (Help, Privacy, Terms, App Version)
    expect(find.text('Setu Help center'), findsOneWidget);
    expect(find.text('Privacy policy'), findsOneWidget);
    expect(find.text('Terms & conditions'), findsOneWidget);
    expect(find.textContaining('Version 1.2.0'), findsOneWidget);
  });

  testWidgets('Tapping on Setu Help center navigates to HelpCenterScreen and pops back',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Scroll down to Help center
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();

    final helpCenterFinder = find.text('Setu Help center');
    await tester.ensureVisible(helpCenterFinder);
    await tester.pumpAndSettle();

    await tester.tap(helpCenterFinder);
    await tester.pumpAndSettle();

    expect(find.text('Help Center'), findsOneWidget);
    expect(find.textContaining('support@setuops.com'), findsWidgets);

    // Pop back using the back button
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Help Center'), findsNothing);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Tapping on Log Out opens LogoutDialog and can be canceled',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Scroll down to Log Out
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();

    final logoutFinder = find.text('Log Out');
    await tester.ensureVisible(logoutFinder);
    await tester.pumpAndSettle();

    await tester.tap(logoutFinder);
    await tester.pumpAndSettle();

    expect(find.byType(LogoutDialog), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.byType(LogoutDialog), findsNothing);
  });

  testWidgets('Tapping on Delete Account opens DeleteAccountDialog and can be canceled',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Scroll down to Delete Account
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -600));
    await tester.pumpAndSettle();

    final deleteFinder = find.text('Delete Account');
    await tester.ensureVisible(deleteFinder);
    await tester.pumpAndSettle();

    await tester.tap(deleteFinder);
    await tester.pumpAndSettle();

    expect(find.byType(DeleteAccountDialog), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.byType(DeleteAccountDialog), findsNothing);
  });

  testWidgets('NavigationScreen switches to Settings tab and renders SettingsScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, child) {
          return const MaterialApp(
            home: NavigationScreen(initialIndex: 4),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Faiaz Hasan'), findsOneWidget);
    expect(find.text('Account Settings'), findsOneWidget);
  });
}
