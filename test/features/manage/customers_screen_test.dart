import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/manage/customers/presentation/customers_screen.dart';
import 'package:setuchat/features/manage/customers/view_models/customers_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<CustomersViewModel>()) {
      locator.registerFactory<CustomersViewModel>(() => CustomersViewModel());
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: CustomersScreen(),
        );
      },
    );
  }

  testWidgets(
      'CustomersScreen renders header, actions, filters, tags, and customer cards',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Customers'), findsOneWidget);
    expect(find.text('Directory of synced contacts and customer history'),
        findsOneWidget);
    expect(find.text('Add Customer'), findsOneWidget);
    expect(find.text('Export to Excel'), findsOneWidget);

    // 2. Filter Bar
    expect(find.text('Search customers...'), findsOneWidget);
    expect(find.text('All Sources'), findsWidgets);
    expect(find.text('All Tiers'), findsOneWidget);

    // 3. Customer 1: Faiaz Hasan details
    expect(find.text('Faiaz Hasan'), findsOneWidget);
    expect(find.text('39124231470523686'), findsOneWidget);
    expect(find.text('Facebook'), findsWidgets);
    expect(find.text('Platinum'), findsWidgets);
    expect(find.text('service_inquiry'), findsOneWidget);
    expect(find.text('product_availability'), findsOneWidget);
    expect(find.text('clarification'), findsOneWidget);
    expect(find.text('Oct 01'), findsOneWidget);

    // 4. Customer 2 & 3: Test customers (scroll to reveal in list)
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Customer (Test)'), findsWidgets);
    expect(find.text('sim_1790525909975'), findsOneWidget);
    expect(find.text('Standard'), findsWidgets);
  });

  testWidgets('All Sources dropdown opens PopupMenuButton with all channel options',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Find the source dropdown button in filter bar
    final sourceDropdown = find.text('All Sources').first;
    await tester.tap(sourceDropdown);
    await tester.pumpAndSettle();

    expect(find.byType(PopupMenuItem<String>), findsNWidgets(5));
    expect(find.text('Web Widget'), findsWidgets);
    expect(find.text('WhatsApp'), findsWidgets);
    expect(find.text('Instagram'), findsWidgets);
  });

  testWidgets('Search query filters customer cards properly and shows empty state',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'Faiaz');
    await tester.pumpAndSettle();

    expect(find.text('Faiaz Hasan'), findsOneWidget);
    expect(find.text('sim_1790525909975'), findsNothing);

    // Non-existent search
    await tester.enterText(searchField, 'Unknown Random User');
    await tester.pumpAndSettle();

    expect(find.text('No customers found'), findsOneWidget);
  });

  testWidgets('Add Customer button opens AddCustomerDialog modal',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final addBtn = find.text('Add Customer');
    await tester.tap(addBtn);
    await tester.pumpAndSettle();

    expect(find.text('Add New Customer'), findsOneWidget);
    expect(find.text('Customer Name *'), findsOneWidget);
    expect(find.text('Contact ID / Phone / UID'), findsOneWidget);
    expect(find.text('Save Customer'), findsOneWidget);
  });

  testWidgets('Tapping customer card or view icon opens CustomerProfileScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Drag slightly to ensure action buttons on the first card are on-screen
    await tester.drag(find.byType(ListView), const Offset(0, -120));
    await tester.pumpAndSettle();

    final viewIcon = find.byIcon(Icons.visibility_outlined).first;
    await tester.tap(viewIcon);
    await tester.pumpAndSettle();

    // 1. Top bar checks
    expect(find.text('Customer Profile'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

    // 2. Profile hero card checks
    expect(find.text('Faiaz Hasan'), findsWidgets);
    expect(find.text('39124231470523686'), findsOneWidget);
    expect(find.text('Search "Faiaz Hasan" on Facebook'), findsOneWidget);
    expect(find.text('Source Channel'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Mirpur 1, Dhaka'), findsOneWidget);
    expect(find.text('Total Orders / LTV'), findsOneWidget);
    expect(find.text('1 orders • ৳8,000'), findsOneWidget);

    // 3. Conversation History section
    expect(find.text('Conversation History'), findsOneWidget);
    expect(find.text('#7d582042'), findsOneWidget);
    expect(find.text('AI Autopilot'), findsWidgets);
    expect(find.text('Resolved'), findsOneWidget);
    expect(find.text('Quick Preview'), findsOneWidget);
    expect(find.text('Inbox'), findsOneWidget);

    // 4. Quick Preview expand test
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -650));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quick Preview'));
    await tester.pumpAndSettle();
    expect(find.text('Recent Transcript Preview'), findsOneWidget);

    // 5. Back navigation
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, 650));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Customers'), findsOneWidget);
  });
}
