import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/manage/products/models/product_model.dart';
import 'package:setuchat/features/manage/products/presentation/products_screen.dart';
import 'package:setuchat/features/manage/products/view_models/products_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<ProductsViewModel>()) {
      locator.registerFactory<ProductsViewModel>(() => ProductsViewModel());
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: ProductsScreen(),
        );
      },
    );
  }

  testWidgets(
      'ProductsScreen renders header, 5 metrics, action buttons, filters and product card',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header checks
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('1 items in your catalog'), findsOneWidget);
    expect(find.text('Add Product'), findsOneWidget);
    expect(find.text('Import'), findsOneWidget);
    expect(find.text('Export to Excel'), findsOneWidget);
    expect(find.text('Connect Store'), findsOneWidget);

    // 2. 5 Metrics Cards checks
    expect(find.text('Total Products'), findsOneWidget);
    expect(find.text('In Stock'), findsWidgets);
    expect(find.text('Low Stock (≤5)'), findsWidgets);
    expect(find.text('Out of Stock'), findsWidgets);
    expect(find.text('Catalog Value'), findsOneWidget);
    expect(find.text('৳8,000'), findsWidgets);

    // 3. Search & Filter elements
    expect(find.text('Search by title, SKU, or category...'), findsOneWidget);
    expect(find.text('All Categories'), findsOneWidget);
    expect(find.text('Newest Added'), findsOneWidget);
    expect(find.text('All Items'), findsWidgets);

    // 4. Initial Product Card details
    expect(find.text('Agri Research paper'), findsOneWidget);
    expect(find.text('SKU: Re-CAT1'), findsOneWidget);
    expect(find.text('Consulting & Advisory'), findsWidgets);
    expect(find.text('60 mins'), findsOneWidget);
    expect(find.text('Paused'), findsOneWidget);
  });

  testWidgets('Connect Store button opens ConnectStoreDialog with platforms',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final connectBtn = find.text('Connect Store');
    await tester.tap(connectBtn);
    await tester.pumpAndSettle();

    expect(find.text('Connect Store'), findsWidgets);
    expect(find.text('Shopify Store'), findsOneWidget);
    expect(find.text('WooCommerce'), findsOneWidget);
    expect(find.text('Custom API / Webhook'), findsOneWidget);
  });

  testWidgets('Add Product button opens AddProductDialog with all form sections',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final addBtn = find.text('Add Product');
    await tester.tap(addBtn);
    await tester.pumpAndSettle();

    expect(find.text('Add New Product'), findsOneWidget);
    expect(find.text('Product Title *'), findsOneWidget);
    expect(find.text('SKU *'), findsOneWidget);
    expect(find.text('Auto'), findsOneWidget);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Price *'), findsOneWidget);
    expect(find.text('Currency'), findsOneWidget);
    expect(find.text('Product URL'), findsOneWidget);
    expect(find.text('Upload from Device'), findsOneWidget);
    expect(find.text('Inventory & Stock'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Search query filters out non-matching products and shows empty state',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'Non-existent product');
    await tester.pumpAndSettle();

    expect(find.text('Agri Research paper'), findsNothing);
    expect(find.text('No products found'), findsOneWidget);
  });

  testWidgets('Toggle view mode switches between Grid and List view',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Default is List view (Icons.grid_view_rounded shown as toggle button)
    final toggleBtn = find.byIcon(Icons.grid_view_rounded);
    expect(toggleBtn, findsOneWidget);

    await tester.tap(toggleBtn);
    await tester.pumpAndSettle();

    // Now switched to Grid view (Icons.view_list_rounded shown as toggle button)
    expect(find.byIcon(Icons.view_list_rounded), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });
}
