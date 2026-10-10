import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/billing_payments/presentation/billing_payments_screen.dart';
import 'package:setuchat/features/settings/billing_payments/presentation/widgets/submit_payment_dialog.dart';
import 'package:setuchat/features/settings/billing_payments/view_models/billing_payments_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<BillingPaymentsViewModel>()) {
      locator.registerFactory<BillingPaymentsViewModel>(
        () => BillingPaymentsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: BillingPaymentsScreen(),
        );
      },
    );
  }

  testWidgets(
      'BillingPaymentsScreen renders Current Plan, Quota Grid, and Vertical Pricing Cards',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Billing & Payments'), findsOneWidget);
    expect(find.text('CURRENT PLAN'), findsOneWidget);
    expect(find.text('TRIAL_EXPIRED'), findsOneWidget);
    expect(find.text('Enterprise Scale'), findsWidgets);
    expect(find.text('Reactivate Workspace'), findsOneWidget);

    // 2. Quota Usage Grid checks
    expect(find.text('Monthly AI Messages'), findsOneWidget);
    expect(find.text('Team Member Seats'), findsOneWidget);
    expect(find.text('Catalog Products'), findsOneWidget);
    expect(find.text('Knowledge Sources'), findsOneWidget);

    // 3. Package Section checks
    expect(find.text('Upgrade or Change Package'), findsOneWidget);
    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('Yearly'), findsOneWidget);
    expect(find.text('Save ~15%'), findsOneWidget);

    // 4. Packages rendered vertically
    expect(find.text('Starter Tier'), findsOneWidget);
    expect(find.text('Growth Pro'), findsOneWidget);
    expect(find.text('MOST POPULAR'), findsOneWidget);

    // 5. Payment Submission History checks
    expect(find.text('Payment Submission History'), findsOneWidget);
    expect(find.text('33243'), findsOneWidget);
    expect(find.text('PENDING VERIFICATION'), findsOneWidget);
  });

  testWidgets('Toggling billing cycle updates price discount',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap Yearly toggle
    final yearlyToggle = find.text('Yearly');
    await tester.ensureVisible(yearlyToggle);
    await tester.tap(yearlyToggle);
    await tester.pumpAndSettle();

    // Should display yearly billing notice
    expect(find.textContaining('billed per year'), findsWidgets);
  });

  testWidgets('Tapping Upgrade opens SubmitPaymentDialog with bKash and TrxID field',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Find Upgrade to Growth Pro button
    final upgradeGrowthBtn = find.text('Upgrade to Growth Pro →');
    await tester.ensureVisible(upgradeGrowthBtn);
    await tester.tap(upgradeGrowthBtn);
    await tester.pumpAndSettle();

    // Dialog appears
    expect(find.byType(SubmitPaymentDialog), findsOneWidget);
    expect(find.text('Submit Payment'), findsOneWidget);
    expect(find.text('bKash Merchant'), findsOneWidget);
    expect(find.text('Nagad Merchant'), findsOneWidget);
    expect(find.text('01886-904123'), findsOneWidget);

    // Enter TrxID and submit
    final trxField = find.byType(TextField);
    await tester.ensureVisible(trxField);
    await tester.enterText(trxField, 'TX9928231');
    await tester.pumpAndSettle();

    final submitBtn = find.text('Submit Verification');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    // Dialog dismissed and history updated
    expect(find.byType(SubmitPaymentDialog), findsNothing);
    expect(find.text('TX9928231'), findsOneWidget);
  });

  testWidgets('SettingsScreen navigates to BillingPaymentsScreen on tile tap',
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

    final billingTile = find.text('Billing & Payments');
    expect(billingTile, findsOneWidget);

    await tester.ensureVisible(billingTile);
    await tester.tap(billingTile);
    await tester.pumpAndSettle();

    expect(find.byType(BillingPaymentsScreen), findsOneWidget);
    expect(find.text('CURRENT PLAN'), findsOneWidget);
  });
}
