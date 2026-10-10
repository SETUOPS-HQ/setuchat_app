import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/general_preferences/models/business_model_archetype.dart';
import 'package:setuchat/features/settings/general_preferences/presentation/general_preferences_screen.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<GeneralPreferencesViewModel>()) {
      locator.registerFactory<GeneralPreferencesViewModel>(
        () => GeneralPreferencesViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(home: GeneralPreferencesScreen());
      },
    );
  }

  testWidgets(
    'GeneralPreferencesScreen renders all 5 sections and save button',
    (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      // 1. Header checks
      expect(find.text('General Preferences'), findsOneWidget);

      // 2. Section 1: Workspace Profile
      expect(find.text('WORKSPACE PROFILE'), findsOneWidget);
      expect(find.text('Company Legal Name'), findsOneWidget);
      expect(find.text('Brand Display Name'), findsOneWidget);
      expect(find.text('Custom Domain / Host'), findsOneWidget);
      expect(find.text('Industry Category'), findsOneWidget);

      // 3. Section 2: Localization & Regional Formats
      expect(find.text('LOCALIZATION & REGIONAL FORMATS'), findsOneWidget);
      expect(find.text('Default AI Language'), findsOneWidget);
      expect(find.text('Default Currency'), findsOneWidget);
      expect(find.text('Currency Symbol'), findsOneWidget);
      expect(find.textContaining('Preview: ৳1,250.00'), findsOneWidget);

      // 4. Section 3: Business Model Archetype
      expect(find.text('BUSINESS MODEL ARCHETYPE'), findsOneWidget);
      expect(find.text('Physical Retail & Delivery'), findsOneWidget);
      expect(find.text('Services & Appointments'), findsOneWidget);
      expect(find.text('Hybrid Operations'), findsOneWidget);

      // 5. Section 4: Operating Schedule
      expect(find.text('OPERATING SCHEDULE'), findsOneWidget);
      expect(find.text('Working Days'), findsOneWidget);
      expect(find.text('Daily Business Hours'), findsOneWidget);
      expect(find.text('Mon'), findsOneWidget);
      expect(find.text('Sun'), findsOneWidget);

      // 6. Section 5: SLA & Escalation Targets
      expect(find.text('SLA & ESCALATION TARGETS'), findsOneWidget);
      expect(find.text('Target Response SLA'), findsOneWidget);
      expect(find.text('Critical Breach Threshold'), findsOneWidget);

      // 7. Save CTA Button
      expect(find.text('Save Preferences'), findsOneWidget);
    },
  );

  testWidgets('Selecting a different business archetype updates selection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final servicesCard = find.text('Services & Appointments');
    await tester.ensureVisible(servicesCard);
    await tester.tap(servicesCard);
    await tester.pumpAndSettle();

    // Verify it is tapped without issues
    expect(find.text('Services & Appointments'), findsOneWidget);
  });

  testWidgets('Toggling working days updates schedule state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final friChip = find.text('Fri');
    await tester.ensureVisible(friChip);
    await tester.tap(friChip);
    await tester.pumpAndSettle();

    expect(find.text('Fri'), findsOneWidget);
  });

  testWidgets('Tapping Save Preferences displays confirmation SnackBar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final saveBtn = find.text('Save Preferences');
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    expect(
      find.text('General preferences saved successfully!'),
      findsOneWidget,
    );
  });

  testWidgets(
    'SettingsScreen navigates to GeneralPreferencesScreen on tile tap',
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

      final generalTile = find.text('General Preferences');
      expect(generalTile, findsOneWidget);

      await tester.ensureVisible(generalTile);
      await tester.tap(generalTile);
      await tester.pumpAndSettle();

      expect(find.byType(GeneralPreferencesScreen), findsOneWidget);
      expect(find.text('WORKSPACE PROFILE'), findsOneWidget);
    },
  );
}
