import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/team_management/presentation/team_management_screen.dart';
import 'package:setuchat/features/settings/team_management/presentation/widgets/invite_team_member_dialog.dart';
import 'package:setuchat/features/settings/team_management/view_models/team_management_view_model.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<TeamManagementViewModel>()) {
      locator.registerFactory<TeamManagementViewModel>(
        () => TeamManagementViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: TeamManagementScreen(),
        );
      },
    );
  }

  testWidgets('TeamManagementScreen renders header, search, tabs, status pills, and member card',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header Checks
    expect(find.text('Team Management'), findsOneWidget);
    expect(find.text('Search employees...'), findsOneWidget);
    expect(find.text('Invite'), findsOneWidget);

    // 2. Tabs Checks
    expect(find.textContaining('Employees'), findsOneWidget);
    expect(find.textContaining('Departments'), findsOneWidget);

    // 3. Status Filters Checks
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Invited'), findsOneWidget);
    expect(find.text('Retired'), findsOneWidget);

    // 4. Initial Member Card Checks
    expect(find.text('faiaz hasan'), findsOneWidget);
    expect(find.text('faiazzhasan@gmail.com'), findsOneWidget);
    expect(find.text('Administration'), findsOneWidget);
    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('0/10'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);

    // 5. Footer summary
    expect(find.text('Showing 1 member'), findsOneWidget);
  });

  testWidgets('Invite button opens dialog and adds new team member',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap Invite Button
    final inviteButton = find.text('Invite');
    await tester.tap(inviteButton);
    await tester.pumpAndSettle();

    expect(find.byType(InviteTeamMemberDialog), findsOneWidget);
    expect(find.text('Invite Team Member'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Temporary Password'), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Randomize'), findsOneWidget);

    // Fill form
    final nameField = find.widgetWithText(TextField, 'e.g. Sarah Connor');
    await tester.enterText(nameField, 'Sarah Connor');

    final emailField = find.widgetWithText(TextField, 'sarah@example.com');
    await tester.enterText(emailField, 'sarah@setuops.com');

    await tester.pumpAndSettle();

    // Tap Send Invitation
    final sendButton = find.text('Send Invitation');
    await tester.ensureVisible(sendButton);
    await tester.pumpAndSettle();
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    // Verify modal dismissed and new member displayed
    expect(find.byType(InviteTeamMemberDialog), findsNothing);
    expect(find.text('Sarah Connor'), findsOneWidget);
    expect(find.text('sarah@setuops.com'), findsOneWidget);
  });

  testWidgets('Searching filters members and clearing restores list',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final searchField = find.widgetWithText(TextField, 'Search employees...');
    await tester.enterText(searchField, 'Unknown person');
    await tester.pumpAndSettle();

    expect(find.text('No members found in this category'), findsOneWidget);

    // Clear search
    await tester.enterText(searchField, '');
    await tester.pumpAndSettle();

    expect(find.text('faiaz hasan'), findsOneWidget);
  });

  testWidgets('Switching to Departments tab renders active departments list',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap Departments Tab
    final departmentsTab = find.textContaining('Departments');
    await tester.tap(departmentsTab);
    await tester.pumpAndSettle();

    expect(find.text('Active Departments'), findsOneWidget);
    expect(find.text('Add Department'), findsOneWidget);
    expect(find.text('Administration'), findsOneWidget);
    expect(find.text('Customer Support'), findsOneWidget);
    expect(find.text('Sales & Onboarding'), findsOneWidget);
  });

  testWidgets('SettingsScreen navigates to TeamManagementScreen on tile tap',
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

    final teamTile = find.text('Team Management');
    await tester.ensureVisible(teamTile);
    await tester.pumpAndSettle();

    await tester.tap(teamTile);
    await tester.pumpAndSettle();

    expect(find.byType(TeamManagementScreen), findsOneWidget);
  });
}
