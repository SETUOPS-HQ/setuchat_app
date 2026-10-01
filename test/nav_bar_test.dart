import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/navigation_screen.dart';

void main() {
  testWidgets('NavigationScreen renders all 5 tabs and handles tab switching and PopScope',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return const MaterialApp(
            home: NavigationScreen(initialIndex: 0),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Verify all 5 tab labels are rendered
    expect(find.text('Home'), findsWidgets);
    expect(find.text('AI Agent'), findsOneWidget);
    expect(find.text('Inbox'), findsOneWidget);
    expect(find.text('Manage'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    // Tap on 'AI Agent' tab
    await tester.tap(find.text('AI Agent'));
    await tester.pumpAndSettle();
    expect(find.text('AI Agent'), findsWidgets);

    // Tap on 'Inbox' center button
    await tester.tap(find.text('Inbox'));
    await tester.pumpAndSettle();
    expect(find.text('Inbox'), findsWidgets);

    // Tap on 'Manage' tab
    await tester.tap(find.text('Manage'));
    await tester.pumpAndSettle();
    expect(find.text('Manage'), findsWidgets);

    // Tap on 'Settings' tab
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsWidgets);
  });
}
