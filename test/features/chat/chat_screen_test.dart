import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/chat/presentation/chat_screen.dart';
import 'package:setuchat/features/chat/view_models/chat_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<ChatViewModel>()) {
      locator.registerFactory<ChatViewModel>(() => ChatViewModel());
    }
  });

  tearDown(() {
    locator.reset();
  });

  group('ChatViewModel Unit Tests', () {
    test('Initializes correctly, toggles AI/Human mode, and sends message', () {
      final vm = ChatViewModel();

      expect(vm.isAiMode, false);
      expect(vm.messages.isNotEmpty, true);

      // Toggle to AI Mode
      vm.toggleAiMode();
      expect(vm.isAiMode, true);

      // Send a message
      final countBefore = vm.messages.length;
      vm.sendMessage('Test message from agent');
      expect(vm.messages.length, countBefore + 1);
      expect(vm.messages.last.text, 'Test message from agent');

      // Polish message with AI
      vm.textController.text = 'hello order';
      vm.polishMessageWithAi();
      expect(vm.textController.text.contains('assist you'), true);

      // Toggle AI suggestions
      expect(vm.showAiSuggestions, false);
      vm.toggleAiSuggestions();
      expect(vm.showAiSuggestions, true);

      // Close conversation
      expect(vm.isClosed, false);
      vm.closeConversation();
      expect(vm.isClosed, true);
    });
  });

  group('ChatScreen Widget Tests', () {
    testWidgets('Renders ChatScreen header, messages, mode toggle, and input bar',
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
              home: ChatScreen(),
            );
          },
        ),
      );

      await tester.pumpAndSettle();

      // 1. Verify Header
      expect(find.text('Faiaz Hasan'), findsOneWidget);
      expect(find.text('Facebook'), findsOneWidget);
      expect(find.text('Human Mode'), findsOneWidget);
      expect(find.text('Close'), findsOneWidget);

      // 1.1 Verify Action Toolbar (Order, Assign, Tags, Customer Intelligence)
      expect(find.text('Order'), findsOneWidget);
      expect(find.byIcon(Icons.shopping_bag_outlined), findsOneWidget);
      expect(find.text('Assign'), findsOneWidget);
      expect(find.text('Tags'), findsOneWidget);
      expect(find.text('Customer Info'), findsOneWidget);
      expect(find.byIcon(Icons.local_offer_outlined), findsOneWidget);
      expect(find.byIcon(Icons.person_outline_rounded), findsWidgets);

      // 2. Initial state: Human Mode and Input Bar visible
      expect(find.text('Polish with AI'), findsOneWidget);
      expect(
          find.text('Type a message, / for quick replies, or paste an image...'),
          findsOneWidget);

      // 3. Switch to AI Mode -> Takeover container replaces Input Bar
      await tester.tap(find.text('Human Mode'));
      await tester.pumpAndSettle();
      expect(find.text('AI Mode'), findsOneWidget);
      expect(find.text('Escalated to Support — AI Answering Queries'),
          findsOneWidget);
      expect(find.text('Needs Human Agent'), findsOneWidget);
      expect(find.text('Accept Chat & Take Over'), findsOneWidget);
      // Input bar is hidden during AI mode
      expect(find.text('Polish with AI'), findsNothing);

      // 4. Tap 'Accept Chat & Take Over' -> Auto switches back to Human Mode
      await tester.tap(find.text('Accept Chat & Take Over'));
      await tester.pumpAndSettle();
      expect(find.text('Human Mode'), findsOneWidget);
      expect(find.text('Human agent accepted the chat and took over from AI.'),
          findsOneWidget);
      // Input bar reappears
      expect(find.text('Polish with AI'), findsOneWidget);

      // 5. Verify Messages
      expect(find.text('hello'), findsOneWidget);
      expect(find.text('hello sir'), findsOneWidget);
      expect(find.text('Agent Response'), findsWidgets);

      // 6. Open AI Suggestions
      await tester.tap(find.byIcon(Icons.auto_awesome_rounded));
      await tester.pumpAndSettle();
      expect(find.text('AI Suggestions (Tap to send):'), findsOneWidget);

      // 7. Tap 'Close' in header -> Text changes to 'Closed', ConversationClosedBar appears
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Closed'), findsOneWidget);
      expect(find.text('Close'), findsNothing);
      expect(find.text('Conversation Closed'), findsOneWidget);
      expect(find.text('This chat has been resolved. Reopen to reply.'),
          findsOneWidget);
      expect(find.text('Reopen & Accept'), findsOneWidget);
      // Input bar is hidden during closed state
      expect(find.text('Polish with AI'), findsNothing);

      // 8. Tap 'Reopen & Accept' -> Chat reopens, header changes back to 'Close', Input bar reappears
      await tester.tap(find.text('Reopen & Accept'));
      await tester.pumpAndSettle();
      expect(find.text('Close'), findsOneWidget);
      expect(find.text('Closed'), findsNothing);
      expect(find.text('Conversation Closed'), findsNothing);
      expect(find.text('Polish with AI'), findsOneWidget);
      expect(
          find.text('Conversation reopened. You can now reply to this customer.'),
          findsOneWidget);
    });

    testWidgets('Opens Create Order dialog with backdrop blur, validates product selection, and places order',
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
              home: ChatScreen(),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      // Tap on Order in toolbar
      await tester.tap(find.text('Order'));
      await tester.pumpAndSettle();

      // 1. Verify Dialog opens with BackdropFilter
      expect(find.byType(BackdropFilter), findsWidgets);
      expect(find.text('Create Order'), findsOneWidget);
      expect(find.text('PRODUCTS'), findsOneWidget);
      expect(find.text('CUSTOMER DETAILS'), findsOneWidget);
      expect(find.text('DELIVERY ZONE'), findsOneWidget);
      expect(find.text('Inside Dhaka'), findsOneWidget);
      expect(find.text('Outside Dhaka'), findsOneWidget);
      expect(find.text('Free'), findsOneWidget);
      expect(find.text('Confirm & Create Order'), findsOneWidget);

      // Verify NO close / cross icon
      expect(find.byIcon(Icons.close), findsNothing);
      expect(find.byIcon(Icons.cancel), findsNothing);

      // Verify prefilled customer details
      expect(find.text('Faiaz Hasan'), findsWidgets);
      expect(find.text('39124231470523686'), findsOneWidget);
      expect(find.text('Mirpur 1, Dhaka'), findsOneWidget);

      // 2. Select product from dropdown
      await tester.ensureVisible(find.text('Select product...'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Select product...'));
      await tester.pumpAndSettle();

      // Tap the first product in the dropdown menu
      await tester.tap(find.text('Premium A4 Paper Ream (500 Sheets) (৳480)').last);
      await tester.pumpAndSettle();

      // Check subtotal updated
      expect(find.text('৳480'), findsWidgets);

      // 3. Confirm and create order
      await tester.ensureVisible(find.text('Confirm & Create Order'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm & Create Order'));
      await tester.pumpAndSettle();

      // Dialog is dismissed
      expect(find.text('PRODUCTS'), findsNothing);

      // Chat receives order confirmation message
      expect(find.textContaining('📦 Order Created!'), findsOneWidget);
      expect(find.textContaining('Premium A4 Paper Ream (500 Sheets)'), findsOneWidget);
    });

    testWidgets('Opens Book Service / Appointment dialog with backdrop blur and places booking',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 3, 844 * 3);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      if (locator.isRegistered<ChatViewModel>()) {
        locator.unregister<ChatViewModel>();
      }
      final vm = ChatViewModel();
      vm.setAppointmentMode(true);
      locator.registerFactory<ChatViewModel>(() => vm);

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, child) {
            return const MaterialApp(
              home: ChatScreen(),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      // Toolbar should now show Book instead of Order
      expect(find.text('Book'), findsOneWidget);
      await tester.tap(find.text('Book'));
      await tester.pumpAndSettle();

      // 1. Verify Dialog opens with BackdropFilter
      expect(find.byType(BackdropFilter), findsWidgets);
      expect(find.text('Book Service / Appointment'), findsOneWidget);
      expect(find.text('SERVICES'), findsOneWidget);
      expect(find.text('CLIENT DETAILS'), findsOneWidget);
      expect(find.text('Appointment Date'), findsOneWidget);
      expect(find.text('Time Slot'), findsOneWidget);
      expect(find.text('10:00 AM - 11:00 AM'), findsOneWidget);
      expect(find.text('Confirm & Schedule Booking'), findsOneWidget);

      // Verify NO close / cross icon
      expect(find.byIcon(Icons.close), findsNothing);
      expect(find.byIcon(Icons.cancel), findsNothing);

      // 2. Select service from dropdown
      await tester.ensureVisible(find.text('Select service offering...'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Select service offering...'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Deluxe Hair Styling & Grooming (৳1200)').last);
      await tester.pumpAndSettle();

      // Verify subtotal
      expect(find.text('৳1200'), findsWidgets);

      // 3. Confirm booking
      await tester.ensureVisible(find.text('Confirm & Schedule Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm & Schedule Booking'));
      await tester.pumpAndSettle();

      // Dialog is dismissed
      expect(find.text('SERVICES'), findsNothing);

      // Chat receives booking message
      expect(find.textContaining('📅 Appointment Booked!'), findsOneWidget);
      expect(find.textContaining('Deluxe Hair Styling & Grooming'), findsOneWidget);
    });

    testWidgets('Opens Customer Intelligence bottom sheet with dynamic actions and AI regeneration',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 3, 844 * 3);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      if (locator.isRegistered<ChatViewModel>()) {
        locator.unregister<ChatViewModel>();
      }
      locator.registerFactory<ChatViewModel>(() => ChatViewModel());

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, child) {
            return const MaterialApp(
              home: ChatScreen(),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      // Tap on Customer Info in action toolbar
      await tester.ensureVisible(find.text('Customer Info'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customer Info'));
      await tester.pumpAndSettle();

      // 1. Verify Header and Sections
      expect(find.text('Customer Intelligence'), findsOneWidget);
      expect(find.text('ORDER ACTIONS'), findsOneWidget);
      expect(find.text('Create New Order'), findsOneWidget);
      expect(find.text('CONTACT DETAILS'), findsOneWidget);
      expect(find.text('CRM Profile'), findsOneWidget);
      expect(find.text('Faiaz Hasan'), findsWidgets);
      expect(find.text('39124231470523686'), findsWidgets);
      expect(find.text('Mirpur 1, Dhaka'), findsWidgets);
      expect(find.text('Visit Facebook Profile'), findsOneWidget);

      // Verify Tags section is NOT present
      expect(find.text('TAGS'), findsNothing);

      // 2. Verify AI Summary & Regenerate
      expect(find.text('AI SUMMARY'), findsOneWidget);
      expect(find.text('Regenerate'), findsOneWidget);
      expect(find.textContaining('Agri Research paper'), findsOneWidget);

      // Tap Regenerate
      await tester.tap(find.text('Regenerate'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Generating...'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      // Summary is regenerated with new AI text
      expect(find.textContaining('bulk document printing'), findsOneWidget);

      // 3. Verify Recent Orders/Bookings section
      expect(find.text('RECENT ORDERS'), findsOneWidget);
      expect(find.text('No past orders found'), findsOneWidget);
    });
  });
}
