import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/settings/channel_integrations/presentation/channel_integrations_screen.dart';
import 'package:setuchat/features/settings/channel_integrations/presentation/widgets/embed_widget_dialog.dart';
import 'package:setuchat/features/settings/channel_integrations/view_models/channel_integrations_view_model.dart';
import 'package:setuchat/features/settings/presentation/settings_screen.dart';
import 'package:setuchat/features/settings/view_models/settings_view_model.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SettingsViewModel>()) {
      locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
    }
    if (!locator.isRegistered<ChannelIntegrationsViewModel>()) {
      locator.registerFactory<ChannelIntegrationsViewModel>(
        () => ChannelIntegrationsViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: ChannelIntegrationsScreen(),
        );
      },
    );
  }

  testWidgets(
      'ChannelIntegrationsScreen renders header, 3 sections, channel cards, and copy widgets',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header check
    expect(find.text('Channel Integrations'), findsOneWidget);

    // 2. Section 1: Connect Messaging Channel
    expect(find.text('CONNECT MESSAGING CHANNEL'), findsOneWidget);
    expect(find.text('Facebook Messenger'), findsOneWidget);
    expect(find.text('Instagram Direct'), findsOneWidget);
    expect(find.text('WhatsApp Business'), findsOneWidget);
    expect(find.text('WebChat Widget'), findsOneWidget);
    expect(find.text('Research Mentor BD'), findsWidgets);

    // 3. Section 2: Connected Accounts
    expect(find.textContaining('CONNECTED ACCOUNTS'), findsOneWidget);
    expect(find.text('Reset Facebook Permissions'), findsOneWidget);
    expect(find.text('Active & Verified'), findsOneWidget);
    expect(find.text('Account ID: 1303081059547497'), findsOneWidget);
    expect(find.text('AI On'), findsOneWidget);

    // 4. Section 3: Meta Webhook Integration Endpoint
    expect(find.text('META WEBHOOK INTEGRATION ENDPOINT'), findsOneWidget);
    expect(find.text('Callback URL'), findsOneWidget);
    expect(find.text('Verify Token'), findsOneWidget);
    expect(find.text('Live Endpoint Diagnostic'), findsOneWidget);
    expect(find.text('Ping Webhook'), findsOneWidget);
  });

  testWidgets('Tapping Embed Widget Code opens embed dialog with snippet',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final embedButton = find.text('Embed Widget Code');
    await tester.ensureVisible(embedButton);
    await tester.pumpAndSettle();

    await tester.tap(embedButton);
    await tester.pumpAndSettle();

    expect(find.byType(EmbedWidgetDialog), findsOneWidget);
    expect(find.text('WebChat Widget Snippet'), findsOneWidget);
    expect(find.text('Copy Widget Snippet'), findsOneWidget);
  });

  testWidgets('Tapping Ping Webhook runs diagnostic and shows response badge',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    final pingBtn = find.text('Ping Webhook');
    await tester.ensureVisible(pingBtn);
    await tester.pumpAndSettle();

    await tester.tap(pingBtn);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Pinging...'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.textContaining('Webhook 200 OK'), findsOneWidget);
  });

  testWidgets(
      'SettingsScreen navigates to ChannelIntegrationsScreen on tile tap',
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

    final channelTile = find.text('Channel Integrations');
    await tester.ensureVisible(channelTile);
    await tester.pumpAndSettle();

    await tester.tap(channelTile);
    await tester.pumpAndSettle();

    expect(find.byType(ChannelIntegrationsScreen), findsOneWidget);
    expect(find.text('CONNECT MESSAGING CHANNEL'), findsOneWidget);
  });
}
