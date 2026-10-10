import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/courier_integrations/models/courier_models.dart';
import 'package:setuchat/features/settings/courier_integrations/presentation/courier_integrations_screen.dart';
import 'package:setuchat/features/settings/courier_integrations/presentation/widgets/courier_config_modal.dart';
import 'package:setuchat/features/settings/courier_integrations/view_models/courier_integrations_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<CourierIntegrationsViewModel>()) {
      locator.registerFactory<CourierIntegrationsViewModel>(
        () => CourierIntegrationsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: CourierIntegrationsScreen(),
        );
      },
    );
  }

  testWidgets(
      'CourierIntegrationsScreen renders header, 4 sections, provider cards, and active courier card',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header
    expect(find.text('Courier Integrations'), findsOneWidget);

    // 2. Section 1: Default Courier
    expect(
      find.text('DEFAULT COURIER FOR 1-CLICK DISPATCH'),
      findsOneWidget,
    );
    expect(find.text('Steadfast Courier'), findsWidgets);
    expect(find.text('Pathao Courier'), findsWidgets);
    expect(find.text('RedX Logistics'), findsWidgets);

    // 3. Section 2: Delivery Zones & Shipping Rates
    expect(find.text('DELIVERY ZONES & SHIPPING RATES'), findsOneWidget);
    expect(find.text('Zone 1 (Local / Standard)'), findsOneWidget);
    expect(find.text('Inside Dhaka'), findsOneWidget);
    expect(find.text('70'), findsOneWidget);
    expect(find.text('Zone 2 (Regional / National)'), findsOneWidget);
    expect(find.text('Outside Dhaka'), findsOneWidget);
    expect(find.text('130'), findsOneWidget);

    // 4. Section 3: Connect Courier Providers
    expect(find.text('CONNECT COURIER PROVIDERS'), findsOneWidget);
    expect(find.text('Setup Steadfast'), findsOneWidget);
    expect(find.text('Setup Pathao'), findsOneWidget);
    expect(find.text('Edit Token'), findsOneWidget);
    expect(find.text('Test Connection'), findsWidgets);

    // 5. Section 4: Active Courier Services
    expect(find.textContaining('ACTIVE COURIER SERVICES'), findsOneWidget);
    expect(find.text('Bearer Token: •••••••••••••••'), findsOneWidget);
    expect(find.text('Configure'), findsOneWidget);
  });

  testWidgets('Selecting a different default courier updates selection',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final pathaoSelector = find.widgetWithText(InkWell, 'Pathao Courier').first;
    await tester.ensureVisible(pathaoSelector);
    await tester.pumpAndSettle();

    await tester.tap(pathaoSelector);
    await tester.pumpAndSettle();

    // Checkmark now appears with Pathao
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
  });

  testWidgets('Tapping Setup Steadfast opens modal and saves credentials',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final setupBtn = find.text('Setup Steadfast');
    await tester.ensureVisible(setupBtn);
    await tester.pumpAndSettle();

    await tester.tap(setupBtn);
    await tester.pumpAndSettle();

    expect(find.byType(CourierConfigModal), findsOneWidget);
    expect(find.text('Configure Steadfast Merchant API'), findsOneWidget);

    final saveBtn = find.text('Save & Authenticate Courier');
    await tester.ensureVisible(saveBtn);
    await tester.pumpAndSettle();
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    expect(find.text('Edit Steadfast'), findsOneWidget);
  });

  testWidgets('Tapping Test on RedX runs connection diagnostic',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final testBtn = find.widgetWithText(OutlinedButton, 'Test').first;
    await tester.ensureVisible(testBtn);
    await tester.pumpAndSettle();

    await tester.tap(testBtn);
    await tester.pump(const Duration(milliseconds: 200));

    await tester.pumpAndSettle();
    expect(
      find.textContaining('test connection verified: 200 OK'),
      findsOneWidget,
    );
  });

  testWidgets(
      'SettingsScreen navigates to CourierIntegrationsScreen on tile tap',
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

    final courierTile = find.text('Courier Integrations');
    await tester.ensureVisible(courierTile);
    await tester.pumpAndSettle();

    await tester.tap(courierTile);
    await tester.pumpAndSettle();

    expect(find.byType(CourierIntegrationsScreen), findsOneWidget);
    expect(
      find.text('DEFAULT COURIER FOR 1-CLICK DISPATCH'),
      findsOneWidget,
    );
  });
}
