import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/manage/saved_replies/presentation/saved_replies_screen.dart';
import 'package:setuchat/features/manage/saved_replies/presentation/widgets/saved_reply_card.dart';
import 'package:setuchat/features/manage/saved_replies/presentation/widgets/saved_reply_dialog.dart';
import 'package:setuchat/features/manage/saved_replies/view_models/saved_replies_view_model.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<SavedRepliesViewModel>()) {
      locator.registerFactory<SavedRepliesViewModel>(
        () => SavedRepliesViewModel(),
      );
    }
  });

  Widget createWidgetUnderTest() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return const MaterialApp(
          home: SavedRepliesScreen(),
        );
      },
    );
  }

  testWidgets('SavedRepliesScreen renders header, search, and seed replies',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // 1. Header Checks
    expect(find.text('Saved Replies'), findsOneWidget);
    expect(
      find.text('Quick responses to insert in chat by typing /shortcut'),
      findsOneWidget,
    );
    expect(find.text('4 Replies'), findsOneWidget);
    expect(find.text('Search replies...'), findsOneWidget);
    expect(find.text('New Reply'), findsOneWidget);

    // 2. Table / Card Items matching screenshot
    expect(find.text('/check'), findsOneWidget);
    expect(find.text('Checking'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('{customer_name}'),
      ),
      findsWidgets,
    );
    expect(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('please confirm'),
      ),
      findsOneWidget,
    );

    expect(find.text('/price?'), findsOneWidget);
    expect(find.text('Dam koto'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('dam 150 taka'),
      ),
      findsOneWidget,
    );

    expect(find.text('Sep 28, 2026'), findsOneWidget);
    expect(find.text('Sep 27, 2026'), findsOneWidget);
  });

  testWidgets('Searching filters replies and clearing restores full list',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Enter "price" into search field
    final searchField = find.byType(TextField).first;
    await tester.enterText(searchField, 'price');
    await tester.pumpAndSettle();

    // Only Dam koto (/price?) should appear
    expect(find.text('Dam koto'), findsOneWidget);
    expect(find.text('Checking'), findsNothing);

    // Clear search
    final clearBtn = find.byIcon(Icons.clear_rounded);
    await tester.tap(clearBtn);
    await tester.pumpAndSettle();

    // All replies restored
    expect(find.text('Checking'), findsOneWidget);
    expect(find.text('Dam koto'), findsOneWidget);
  });

  testWidgets('New Saved Reply dialog opens, variable chip inserts, and creates reply',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap "+ New Reply"
    final newReplyBtn = find.text('New Reply');
    await tester.tap(newReplyBtn);
    await tester.pumpAndSettle();

    // Verify dialog opened
    expect(find.byType(SavedReplyDialog), findsOneWidget);
    expect(find.text('New Saved Reply'), findsOneWidget);
    expect(find.text('Title *'), findsNothing); // label uses rich text
    expect(find.text('e.g. Delivery Information'), findsOneWidget);
    expect(find.text('Team Shared'), findsOneWidget);
    expect(find.text('Only Me'), findsOneWidget);

    // Fill Title
    final textFields = find.descendant(
      of: find.byType(SavedReplyDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(textFields.at(0), 'Return Policy');

    // Fill Shortcut (e.g. return)
    await tester.enterText(textFields.at(1), 'return');

    // Fill Content
    await tester.enterText(textFields.at(2), 'Dear customer, our policy is ');

    // Tap variable chip {customer_name}
    final variableChip = find.text('{customer_name}');
    await tester.ensureVisible(variableChip);
    await tester.pumpAndSettle();
    await tester.tap(variableChip);
    await tester.pumpAndSettle();

    // Verify variable appended to content
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is TextField &&
            w.controller?.text ==
                'Dear customer, our policy is {customer_name}',
      ),
      findsOneWidget,
    );

    // Tap "Save Reply" button
    final saveBtn = find.text('Save Reply');
    await tester.ensureVisible(saveBtn);
    await tester.pumpAndSettle();
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    // Verify dialog closed and new item exists
    expect(find.byType(SavedReplyDialog), findsNothing);
    expect(find.text('Return Policy'), findsOneWidget);
    expect(find.text('/return'), findsOneWidget);
  });

  testWidgets('Deleting a saved reply shows confirmation and removes it',
      (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Find the delete button of the first card
    final deleteButtons = find.byIcon(Icons.delete_outline_rounded);
    await tester.tap(deleteButtons.first);
    await tester.pumpAndSettle();

    // Confirmation dialog
    expect(find.text('Delete Saved Reply'), findsOneWidget);

    // Tap confirm "Delete"
    final confirmDeleteBtn = find.widgetWithText(ElevatedButton, 'Delete');
    await tester.tap(confirmDeleteBtn);
    await tester.pumpAndSettle();

    // First item Checking is deleted
    expect(find.text('Checking'), findsNothing);
    expect(find.text('Saved reply "Checking" deleted'), findsOneWidget);
  });
}
