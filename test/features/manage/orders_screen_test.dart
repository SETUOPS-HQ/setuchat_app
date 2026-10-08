import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/manage/orders/models/order_model.dart';
import 'package:setuchat/features/manage/orders/presentation/orders_screen.dart';
import 'package:setuchat/features/manage/orders/view_models/orders_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<OrdersViewModel>()) {
      locator.registerFactory<OrdersViewModel>(() => OrdersViewModel());
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: OrdersScreen(),
        );
      },
    );
  }

  testWidgets(
      'OrdersScreen renders header, 5 metrics, filter tabs and initial order card',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('1 customer orders recorded'), findsOneWidget);
    expect(find.text('Dispatch'), findsOneWidget);
    expect(find.text('Export to Excel'), findsOneWidget);
    expect(find.text('Courier'), findsOneWidget);

    // 2. 5 Metrics Cards checks
    expect(find.text('Pending'), findsWidgets);
    expect(find.text('Confirmed'), findsWidgets);
    expect(find.text('Shipped'), findsWidgets);
    expect(find.text('Delivered'), findsWidgets);
    expect(find.text('Revenue'), findsOneWidget);
    expect(find.text('৳8,000'), findsWidgets);

    // 3. Filter tabs check
    expect(find.text('All Orders'), findsOneWidget);

    // 4. Initial Order Card details
    expect(find.text('#1001-259B'), findsOneWidget);
    expect(find.text('BOOKING'), findsOneWidget);
    expect(find.text('Faiaz Hasan'), findsOneWidget);
    expect(find.text('01521759545'), findsOneWidget);
    expect(find.text('Agri Research paper'), findsOneWidget);
    expect(find.text('28 Sept 2026'), findsOneWidget);
  });

  testWidgets('Dispatch opens courier selection sheet with all options',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final dispatchBtn = find.text('Dispatch');
    await tester.tap(dispatchBtn);
    await tester.pumpAndSettle();

    expect(find.text('SELECT COURIER:'), findsOneWidget);
    expect(find.text('Default Courier'), findsOneWidget);
    expect(find.text('Steadfast Courier'), findsOneWidget);
    expect(find.text('Pathao Courier'), findsOneWidget);
    expect(find.text('RedX Courier'), findsOneWidget);

    // Select Steadfast
    await tester.tap(find.text('Steadfast Courier'));
    await tester.pumpAndSettle();
  });

  testWidgets('Courier opens modal with courier statuses',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final courierBtn = find.text('Courier');
    await tester.ensureVisible(courierBtn);
    await tester.pumpAndSettle();

    await tester.tap(courierBtn);
    await tester.pumpAndSettle();

    expect(find.text('Steadfast Courier'), findsOneWidget);
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('Pathao Courier'), findsOneWidget);
    expect(find.text('RedX Courier'), findsOneWidget);

    // Close dialog
    final closeBtn = find.byIcon(Icons.close_rounded);
    await tester.tap(closeBtn);
    await tester.pumpAndSettle();
  });

  testWidgets('Delete order removes card from list and updates empty state',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    expect(find.text('#1001-259B'), findsOneWidget);

    // Ensure delete button is visible and tap
    final deleteBtn = find.text('Delete');
    await tester.ensureVisible(deleteBtn);
    await tester.pumpAndSettle();

    await tester.tap(deleteBtn);
    await tester.pumpAndSettle();

    // Confirm dialog appears
    expect(find.text('Delete Order'), findsOneWidget);
    expect(
      find.text(
          'Are you sure you want to delete order #1001-259B? This action cannot be undone.'),
      findsOneWidget,
    );

    // Tap confirm delete
    final confirmBtn = find.widgetWithText(ElevatedButton, 'Delete');
    await tester.tap(confirmBtn);
    await tester.pumpAndSettle();

    // Card should be deleted, empty state shown
    expect(find.text('#1001-259B'), findsNothing);
    expect(find.text('No orders found'), findsOneWidget);
  });

  testWidgets('Filter search updates list accurately',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'NonExistent');
    await tester.pumpAndSettle();

    expect(find.text('#1001-259B'), findsNothing);
    expect(find.text('No orders found'), findsOneWidget);

    await tester.enterText(searchField, 'Faiaz');
    await tester.pumpAndSettle();

    expect(find.text('#1001-259B'), findsOneWidget);
  });
}
