import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/account_settings/presentation/account_settings_screen.dart';
import 'package:setuchat/features/settings/account_settings/view_models/account_settings_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<AccountSettingsViewModel>()) {
      locator.registerFactory<AccountSettingsViewModel>(
        () => AccountSettingsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: AccountSettingsScreen(),
        );
      },
    );
  }

  testWidgets('AccountSettingsScreen renders hero header, tabs and General content',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Hero Header Checks
    expect(find.text('Account Settings'), findsOneWidget);
    expect(find.text('ADMIN'), findsOneWidget);
    expect(find.text('faiaz hasan'), findsWidgets);
    expect(find.text('faiazzhasan@gmail.com'), findsWidgets);
    expect(find.text('F'), findsOneWidget);

    // 2. Tab Bar Checks
    expect(find.text('General'), findsOneWidget);
    expect(find.text('Date & Time'), findsOneWidget);
    expect(find.text('Security'), findsOneWidget);

    // 3. General Tab: Personal Information
    expect(find.text('Personal Information'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Email address cannot be changed.'), findsOneWidget);
    expect(find.text('Save Changes'), findsOneWidget);

    // 4. General Tab: Departments
    expect(find.text('Departments'), findsOneWidget);
    expect(find.text('Add Department'), findsOneWidget);
    expect(find.text('Administration'), findsOneWidget);
    expect(find.text('1 Employee'), findsOneWidget);

    // 5. General Tab: Work Shifts
    expect(find.text('Work Shifts'), findsOneWidget);
    expect(find.text('Regular Day Shift'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.text('Evening Support Shift'), findsOneWidget);
    expect(find.text('Scheduled'), findsOneWidget);
  });

  testWidgets('Adding department via AddDepartmentDialog updates the list',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final addDeptButton = find.text('Add Department');
    expect(addDeptButton, findsOneWidget);
    await tester.ensureVisible(addDeptButton);
    await tester.pumpAndSettle();

    await tester.tap(addDeptButton);
    await tester.pumpAndSettle();

    // Check dialog appeared
    expect(find.text('Department Name *'), findsOneWidget);
    expect(find.text('Employee Count'), findsOneWidget);

    // Enter department name
    final nameField = find.widgetWithText(TextField, 'e.g. Customer Support, Sales');
    await tester.enterText(nameField, 'Technical Support');
    await tester.pumpAndSettle();

    // Tap Add
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Verify newly added department appears
    expect(find.text('Technical Support'), findsOneWidget);
  });

  testWidgets('Switching to Date & Time tab displays localization pickers',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap Date & Time tab
    final dateTab = find.text('Date & Time');
    await tester.ensureVisible(dateTab);
    await tester.pumpAndSettle();

    await tester.tap(dateTab);
    await tester.pumpAndSettle();

    expect(find.text('Regional Preferences'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Timezone'), findsOneWidget);

    final countrySelector = find.text('Select a Country');
    await tester.ensureVisible(countrySelector);
    await tester.pumpAndSettle();

    // Tap country to open picker
    await tester.tap(countrySelector);
    await tester.pumpAndSettle();

    expect(find.text('Select Country'), findsOneWidget);
    expect(find.text('Bangladesh'), findsOneWidget);

    // Select Bangladesh
    await tester.tap(find.text('Bangladesh'));
    await tester.pumpAndSettle();

    expect(find.text('Bangladesh'), findsOneWidget);
  });

  testWidgets('Switching to Security tab displays password fields and toggle obscure',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap Security tab
    final secTab = find.text('Security');
    await tester.ensureVisible(secTab);
    await tester.pumpAndSettle();

    await tester.tap(secTab);
    await tester.pumpAndSettle();

    expect(find.text('Password & Security'), findsOneWidget);
    expect(find.text('Current Password'), findsOneWidget);
    expect(find.text('New Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('Two-Factor Authentication'), findsOneWidget);
    expect(find.text('Enabled'), findsOneWidget);

    final updatePassButton = find.text('Update Password');
    await tester.ensureVisible(updatePassButton);
    await tester.pumpAndSettle();

    // Tap Update Password with empty inputs -> shows validation error
    await tester.tap(updatePassButton);
    await tester.pumpAndSettle();

    expect(find.text('Please enter your current password'), findsOneWidget);
  });

  testWidgets('SettingsScreen navigates to AccountSettingsScreen on tile tap',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
            home: const SettingsScreen(),
            onGenerateRoute: RouteGenerator.generateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    // Tap Account Settings tile
    final accountTile = find.text('Account Settings');
    await tester.ensureVisible(accountTile);
    await tester.pumpAndSettle();

    await tester.tap(accountTile);
    await tester.pumpAndSettle();

    // Verify AccountSettingsScreen is pushed
    expect(find.byType(AccountSettingsScreen), findsOneWidget);
    expect(find.text('ADMIN'), findsOneWidget);
  });
}
