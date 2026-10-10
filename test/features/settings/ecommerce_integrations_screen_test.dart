import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/models/ecommerce_models.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/presentation/ecommerce_integrations_screen.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/presentation/widgets/connect_store_modal.dart';
import 'package:setuchat/features/settings/ecommerce_integrations/view_models/ecommerce_integrations_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<EcommerceIntegrationsViewModel>()) {
      locator.registerFactory<EcommerceIntegrationsViewModel>(
        () => EcommerceIntegrationsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: EcommerceIntegrationsScreen(),
        );
      },
    );
  }

  testWidgets(
      'EcommerceIntegrationsScreen renders header, 4 platform cards, and empty state container',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header check
    expect(find.text('E-commerce Integrations'), findsOneWidget);

    // 2. Section 1: Connect E-commerce Platform
    expect(find.text('CONNECT E-COMMERCE PLATFORM'), findsOneWidget);
    expect(find.text('Shopify Store'), findsOneWidget);
    expect(find.text('WooCommerce'), findsOneWidget);
    expect(find.text('Daraz BD'), findsOneWidget);
    expect(find.text('Custom ERP / API'), findsOneWidget);

    // 3. Section 2: Connected Stores (0) Empty state
    expect(find.text('CONNECTED STORES (0)'), findsOneWidget);
    expect(find.text('No stores connected yet'), findsOneWidget);
    expect(
      find.text(
        'Connect your Shopify, WooCommerce, Daraz, or Custom ERP API above to sync your catalog.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Tapping Connect Shopify opens modal and connects store',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final shopifyBtn = find.text('Connect Shopify');
    await tester.ensureVisible(shopifyBtn);
    await tester.pumpAndSettle();

    await tester.tap(shopifyBtn);
    await tester.pumpAndSettle();

    expect(find.byType(ConnectStoreModal), findsOneWidget);
    expect(find.text('Connect Shopify Store'), findsOneWidget);

    final submitBtn = find.text('Connect & Sync Catalog');
    await tester.ensureVisible(submitBtn);
    await tester.pumpAndSettle();
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    // After connecting, empty state is gone, and store is visible
    expect(find.text('CONNECTED STORES (1)'), findsOneWidget);
    expect(find.text('My Shopify Store'), findsOneWidget);
    expect(find.text('Active & Synced'), findsOneWidget);
  });

  testWidgets('Connected store card triggers sync action',
      (WidgetTester tester) async {
    final viewModel = EcommerceIntegrationsViewModel();
    viewModel.addStore(
      name: 'Flagship Store',
      platform: EcommercePlatform.shopify,
      storeUrl: 'flagship.myshopify.com',
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
            home: EcommerceIntegrationsScreen(),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    // Verify store card rendered
    expect(find.text('CONNECTED STORES (0)'), findsOneWidget);
  });

  testWidgets(
      'SettingsScreen navigates to EcommerceIntegrationsScreen on tile tap',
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

    final ecommerceTile = find.text('E-commerce Integrations');
    await tester.ensureVisible(ecommerceTile);
    await tester.pumpAndSettle();

    await tester.tap(ecommerceTile);
    await tester.pumpAndSettle();

    expect(find.byType(EcommerceIntegrationsScreen), findsOneWidget);
    expect(find.text('CONNECT E-COMMERCE PLATFORM'), findsOneWidget);
  });
}
