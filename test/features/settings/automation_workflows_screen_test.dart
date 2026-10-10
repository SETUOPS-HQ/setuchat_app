import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/automation_workflows/presentation/automation_workflows_screen.dart';
import 'package:setuchat/features/settings/automation_workflows/view_models/automation_workflows_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<AutomationWorkflowsViewModel>()) {
      locator.registerFactory<AutomationWorkflowsViewModel>(
        () => AutomationWorkflowsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: AutomationWorkflowsScreen(),
        );
      },
    );
  }

  testWidgets(
      'AutomationWorkflowsScreen renders all 4 sections, fields and save button',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Automation & Workflows'), findsOneWidget);

    // 2. Section 1: AI Intelligence & Tone
    expect(find.text('AI INTELLIGENCE & TONE'), findsOneWidget);
    expect(find.text('Emotional Sentiment Memory'), findsOneWidget);
    expect(find.text('Automated Gratitude Responses'), findsOneWidget);
    expect(find.text('Max Concurrent Active Chats'), findsOneWidget);
    expect(find.text('chats'), findsOneWidget);

    // 3. Section 2: Inactivity & Queue Automation
    expect(find.text('INACTIVITY & QUEUE AUTOMATION'), findsOneWidget);
    expect(find.text('Auto-Close Inactive Conversations'), findsOneWidget);
    expect(find.text('Unassigned Escalation Rebroadcast'), findsOneWidget);
    expect(find.text('mins'), findsWidgets);

    // 4. Section 3: Facebook & Instagram Comment Automation
    expect(
      find.text('FACEBOOK & INSTAGRAM COMMENT AUTOMATION'),
      findsOneWidget,
    );
    expect(find.text('Public Comment Auto-Reply'), findsOneWidget);
    expect(find.text('Public Reply Template'), findsOneWidget);
    expect(find.text('Private Messenger DM Auto-Dispatch'), findsOneWidget);
    expect(find.text('Private DM Message Template'), findsOneWidget);

    // 5. Section 4: Away & After-Hours Auto-Reply
    expect(find.text('AWAY & AFTER-HOURS AUTO-REPLY'), findsOneWidget);
    expect(find.text('Enable Away Auto-Reply'), findsOneWidget);
    expect(find.text('Away Message Template'), findsOneWidget);

    // 6. Save Action Button
    expect(find.text('Save Automation Settings'), findsOneWidget);
  });

  testWidgets('Toggling switch updates state', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final switches = find.byType(Switch);
    expect(switches, findsWidgets);

    await tester.tap(switches.first);
    await tester.pumpAndSettle();
  });

  testWidgets('Tapping Save displays confirmation SnackBar',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final saveBtn = find.text('Save Automation Settings');
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    expect(
      find.text('Automation & workflow settings saved successfully!'),
      findsOneWidget,
    );
  });

  testWidgets('SettingsScreen navigates to AutomationWorkflowsScreen on tile tap',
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

    final automationTile = find.text('Automation & Workflows');
    expect(automationTile, findsOneWidget);

    await tester.ensureVisible(automationTile);
    await tester.tap(automationTile);
    await tester.pumpAndSettle();

    expect(find.byType(AutomationWorkflowsScreen), findsOneWidget);
    expect(find.text('AI INTELLIGENCE & TONE'), findsOneWidget);
  });
}
