import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/manage/presentation/manage_screen.dart';
import 'package:setuchat/features/manage/presentation/widgets/manage_topic_card.dart';
import 'package:setuchat/features/manage/saved_replies/view_models/saved_replies_view_model.dart';
import 'package:setuchat/features/manage/view_models/manage_view_model.dart';
import 'package:setuchat/features/navigation_screen.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<ManageViewModel>()) {
      locator.registerFactory<ManageViewModel>(() => ManageViewModel());
    }
    if (!locator.isRegistered<SavedRepliesViewModel>()) {
      locator.registerFactory<SavedRepliesViewModel>(
          () => SavedRepliesViewModel());
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: ManageScreen(),
        );
      },
    );
  }

  testWidgets('ManageScreen renders header, business summary and all 4 topics',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Manage'), findsOneWidget);
    expect(
      find.text('Business operations, store catalog & quick tools'),
      findsOneWidget,
    );

    // 2. Business Summary Card checks
    expect(find.text('Setu Business Hub'), findsOneWidget);
    expect(find.text('Store Live'), findsOneWidget);
    expect(find.text('Commerce & Automation'), findsOneWidget);

    // 3. Four Main Topic Cards checks
    expect(find.text('Orders'), findsWidgets);
    expect(find.text('Products'), findsWidgets);
    expect(find.text('Customers'), findsWidgets);
    expect(find.text('Save replies'), findsOneWidget);

    // 4. Badges and tags check
    expect(find.text('Sales'), findsOneWidget);
    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Audience'), findsOneWidget);
    expect(find.text('Shortcuts'), findsOneWidget);
  });

  testWidgets('Tapping on Orders and Save replies navigates to their screens',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap on Orders ManageTopicCard -> opens OrdersScreen
    final ordersFinder = find.widgetWithText(ManageTopicCard, 'Orders');
    await tester.tap(ordersFinder);
    await tester.pumpAndSettle();

    expect(find.text('#1001-259B'), findsOneWidget);
    expect(find.text('Dispatch'), findsOneWidget);

    // Pop back to ManageScreen
    final backFinder = find.byIcon(Icons.arrow_back_ios_new_rounded);
    await tester.tap(backFinder);
    await tester.pumpAndSettle();

    // Tap on Save replies card -> navigates to SavedRepliesScreen
    final repliesFinder = find.widgetWithText(ManageTopicCard, 'Save replies');
    await tester.ensureVisible(repliesFinder);
    await tester.pumpAndSettle();

    await tester.tap(repliesFinder);
    await tester.pumpAndSettle();

    expect(find.text('Saved Replies'), findsOneWidget);
    expect(find.text('/check'), findsOneWidget);
    expect(find.text('Checking'), findsOneWidget);
  });

  testWidgets('NavigationScreen switches to Manage tab and shows ManageScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, child) {
          return const MaterialApp(
            home: NavigationScreen(initialIndex: 3),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    // Verify ManageScreen is active
    expect(find.byType(ManageScreen), findsOneWidget);
    expect(find.text('Setu Business Hub'), findsOneWidget);
    expect(find.text('Save replies'), findsOneWidget);
  });
}
