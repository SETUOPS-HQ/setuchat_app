import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/inbox/models/inbox_conversation_model.dart';
import 'package:setuchat/features/inbox/presentation/inbox_screen.dart';
import 'package:setuchat/features/inbox/view_models/inbox_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<InboxViewModel>()) {
      locator.registerFactory<InboxViewModel>(() => InboxViewModel());
    }
  });

  tearDown(() {
    locator.reset();
  });

  group('InboxViewModel Tests', () {
    test('Initializes with 5 conversations and handles filters', () {
      final vm = InboxViewModel();

      expect(vm.filteredConversations.length, 5);
      expect(vm.selectedContactFilter, ContactFilterType.allContacts);
      expect(vm.selectedChannel, ChannelFilterType.all);

      // Filter by Channel: WhatsApp (Nusrat Jahan, Fariha Islam)
      vm.setChannelFilter(ChannelFilterType.whatsapp);
      expect(vm.filteredConversations.length, 2);

      // Reset Channel Filter to All Channels
      vm.setChannelFilter(ChannelFilterType.all);
      expect(vm.filteredConversations.length, 5);

      // Search Query
      vm.onSearchChanged('Mahmudul');
      expect(vm.filteredConversations.length, 1);
      expect(vm.filteredConversations.first.customerName, 'Mahmudul Rahman');

      // Clear Search
      vm.clearSearch();
      expect(vm.filteredConversations.length, 5);

      // Mark as read
      vm.markAsRead('1');
      expect(vm.filteredConversations.first.unreadCount, 0);
    });
  });

  group('InboxScreen Widget Tests', () {
    testWidgets('InboxScreen renders header, filters, search, and cards',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 3, 844 * 3);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, child) {
            return const MaterialApp(
              home: InboxScreen(),
            );
          },
        ),
      );

      await tester.pumpAndSettle();

      // 1. Verify Header
      expect(find.text('Inbox'), findsOneWidget);
      expect(find.text('All customer conversations in one place'),
          findsOneWidget);

      // 2. Verify Filter buttons & Search bar
      expect(find.text('All Contacts'), findsOneWidget);
      expect(find.text('All Channels'), findsOneWidget);
      expect(find.text('Search customer,phone,message...'), findsOneWidget);
      expect(find.text('View All'), findsOneWidget);

      // 3. Verify conversation items
      expect(find.text('Mahmudul Rahman'), findsOneWidget);
      expect(find.text('Nusrat Jahan'), findsOneWidget);
      expect(find.text('Tech Valley BD'), findsOneWidget);
      expect(find.text('Omicha Parvin'), findsOneWidget);
      expect(find.text('Fariha Islam'), findsOneWidget);

      // 4. Verify tags
      expect(find.text('AI Handling'), findsWidgets);
      expect(find.text('Needs Human'), findsOneWidget);
      expect(find.text('Product Inquiry'), findsOneWidget);
    });
  });
}
