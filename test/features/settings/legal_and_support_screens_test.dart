import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/help_center/presentation/help_center_screen.dart';
import 'package:setuchat/features/settings/privacy_policy/presentation/privacy_policy_screen.dart';
import 'package:setuchat/features/settings/terms_conditions/presentation/terms_conditions_screen.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
  });

  Widget wrapWithScreenUtil(Widget child) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, _) => MaterialApp(
        home: child,
      ),
    );
  }

  group('HelpCenterScreen Tests', () {
    testWidgets('renders header, search bar, quick channels, and FAQ items',
        (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const HelpCenterScreen()));
      await tester.pumpAndSettle();

      // Header
      expect(find.text('Help Center'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

      // Search field
      expect(
        find.text('Search help topics, FAQs or guides...'),
        findsOneWidget,
      );

      // Quick contact channels
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Docs'), findsOneWidget);
      expect(find.text('24/7 Desk'), findsOneWidget);

      // Frequently asked questions
      expect(find.text('FREQUENTLY ASKED QUESTIONS'), findsOneWidget);
      expect(
        find.text('How do I connect Facebook Messenger & WhatsApp?'),
        findsOneWidget,
      );
      expect(
        find.text('How do I customize AI automated replies and bot prompts?'),
        findsOneWidget,
      );

      // Expand an FAQ item
      await tester.tap(
        find.text('How do I connect Facebook Messenger & WhatsApp?'),
      );
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Navigate to Settings > Channel Integrations'),
        findsOneWidget,
      );

      // Search functionality
      await tester.enterText(find.byType(TextField), 'Shopify');
      await tester.pumpAndSettle();

      expect(
        find.text('How do I synchronize my Shopify or WooCommerce catalog?'),
        findsOneWidget,
      );
      expect(
        find.text('How do I connect Facebook Messenger & WhatsApp?'),
        findsNothing,
      );

      // Clear search
      await tester.tap(find.byIcon(Icons.clear_rounded));
      await tester.pumpAndSettle();

      expect(
        find.text('How do I connect Facebook Messenger & WhatsApp?'),
        findsOneWidget,
      );
    });

    testWidgets('Tapping Contact Support shows SnackBar', (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const HelpCenterScreen()));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -600));
      await tester.pumpAndSettle();

      final supportBtnFinder = find.text('Contact Support Team');
      await tester.ensureVisible(supportBtnFinder);
      await tester.pumpAndSettle();
      expect(supportBtnFinder, findsOneWidget);

      await tester.tap(supportBtnFinder);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Support ticket channel: support@setuops.com'),
        findsOneWidget,
      );
    });
  });

  group('PrivacyPolicyScreen Tests', () {
    testWidgets('renders header, version badge, and all policy sections',
        (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const PrivacyPolicyScreen()));
      await tester.pumpAndSettle();

      // Header
      expect(find.text('Privacy Policy'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

      // Version badge
      expect(
        find.textContaining('Effective: October 2026'),
        findsOneWidget,
      );

      // Section titles
      expect(find.text('Information We Collect'), findsOneWidget);
      expect(find.text('How We Use Your Information'), findsOneWidget);
      expect(find.text('Data Security & Storage Standards'), findsOneWidget);

      // Scroll down
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -500));
      await tester.pumpAndSettle();

      expect(find.text('Third-Party Channel & API Disclosures'), findsOneWidget);
      expect(find.text('Data Retention & Merchant Rights'), findsOneWidget);
      expect(find.text('Contact Our Data Protection Office'), findsOneWidget);
    });
  });

  group('TermsConditionsScreen Tests', () {
    testWidgets('renders header, version badge, and all terms sections',
        (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const TermsConditionsScreen()));
      await tester.pumpAndSettle();

      // Header
      expect(find.text('Terms & Conditions'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

      // Version badge
      expect(
        find.textContaining('Effective: October 2026'),
        findsOneWidget,
      );

      // Section titles
      expect(find.text('Acceptance of Terms'), findsOneWidget);
      expect(find.text('Account Registration & Security'), findsOneWidget);
      expect(find.text('Permitted Use & AI Messaging Conduct'), findsOneWidget);

      // Scroll down
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -500));
      await tester.pumpAndSettle();

      expect(
        find.text('Third-Party Integrations & Carrier Gateway'),
        findsOneWidget,
      );
      expect(
        find.text('Subscription Fees, Renewals & Cancellation'),
        findsOneWidget,
      );
      expect(
        find.text('Intellectual Property & Merchant Ownership'),
        findsOneWidget,
      );
    });
  });

  group('SettingsScreen navigation to Legal & Support Screens', () {
    testWidgets('navigates to PrivacyPolicyScreen on tap and pops back',
        (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const SettingsScreen()));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();

      final privacyFinder = find.text('Privacy policy');
      await tester.ensureVisible(privacyFinder);
      await tester.pumpAndSettle();

      await tester.tap(privacyFinder);
      await tester.pumpAndSettle();

      expect(find.text('Privacy Policy'), findsOneWidget);
      expect(find.text('Information We Collect'), findsOneWidget);

      // Pop back
      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Privacy Policy'), findsNothing);
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('navigates to TermsConditionsScreen on tap and pops back',
        (tester) async {
      await tester.pumpWidget(wrapWithScreenUtil(const SettingsScreen()));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();

      final termsFinder = find.text('Terms & conditions');
      await tester.ensureVisible(termsFinder);
      await tester.pumpAndSettle();

      await tester.tap(termsFinder);
      await tester.pumpAndSettle();

      expect(find.text('Terms & Conditions'), findsOneWidget);
      expect(find.text('Acceptance of Terms'), findsOneWidget);

      // Pop back
      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Terms & Conditions'), findsNothing);
      expect(find.text('Settings'), findsOneWidget);
    });
  });
}
