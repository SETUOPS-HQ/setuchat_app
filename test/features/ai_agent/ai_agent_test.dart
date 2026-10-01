import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/ai_agent/presentation/ai_agent_screen.dart';
import 'package:setuchat/features/ai_agent/presentation/test_simulator_screen.dart';
import 'package:setuchat/features/ai_agent/presentation/widgets/human_handover_view.dart';
import 'package:setuchat/features/ai_agent/presentation/widgets/upload_file_dialog.dart';
import 'package:setuchat/features/ai_agent/view_models/ai_agent_view_model.dart';
import 'package:setuchat/features/auth/widgets/auth_button.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    if (!locator.isRegistered<AiAgentViewModel>()) {
      locator.registerFactory<AiAgentViewModel>(() => AiAgentViewModel());
    }
  });

  tearDown(() {
    locator.reset();
  });

  testWidgets('AiAgentScreen renders centered title, tabs and empty state',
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
            home: AiAgentScreen(),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Verify centered title & subtitle
    expect(find.text('AI Agent'), findsOneWidget);
    expect(find.text('Manage AI Knowledge & Behavior'), findsOneWidget);

    // Verify Assistant badge and Test Agent
    expect(find.text('Assistant1'), findsOneWidget);
    expect(find.text('Test Agent'), findsOneWidget);

    // Verify tabs
    expect(find.text('Knowledge Base'), findsOneWidget);
    expect(find.text('Configure & Persona'), findsOneWidget);
    expect(find.text('Human Handover'), findsOneWidget);

    // Verify Knowledge Base view content
    expect(find.text('Business Knowledge Sources'), findsOneWidget);
    expect(find.text('+ Add Website'), findsOneWidget);
    expect(find.text('+ Upload File'), findsOneWidget);
    expect(
      find.text(
        'No knowledge sources connected yet. Add your store website or upload a catalog file.',
      ),
      findsOneWidget,
    );

    // Switch to Configure & Persona tab
    await tester.tap(find.text('Configure & Persona'));
    await tester.pumpAndSettle();
    expect(find.text('Agent Identity & Tone'), findsOneWidget);
    expect(find.text('Tone of Voice'), findsOneWidget);
    expect(find.text('Primary / Default Language'), findsOneWidget);
    expect(find.text('Store Rules & Business Instructions'), findsOneWidget);

    // Switch back to Knowledge Base tab
    await tester.tap(find.text('Knowledge Base'));
    await tester.pumpAndSettle();
    expect(find.text('Business Knowledge Sources'), findsOneWidget);
  });

  testWidgets('Configure & Persona dynamically updates Agent Name badge and saves changes',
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
            home: AiAgentScreen(),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Switch to Configure & Persona tab
    await tester.tap(find.text('Configure & Persona'));
    await tester.pumpAndSettle();

    // Verify initial badge is A / Assistant1
    expect(find.text('Assistant1'), findsWidgets);
    expect(find.text('A'), findsOneWidget);

    // Change Agent Name to "SetuBot"
    final agentNameField = find.widgetWithText(TextField, 'Assistant1');
    await tester.enterText(agentNameField, 'SetuBot');
    await tester.pumpAndSettle();

    // Badge initial and name should dynamically update without hardcoding!
    expect(find.text('SetuBot'), findsWidgets);
    expect(find.text('S'), findsOneWidget);

    // Select "Friendly" tone
    await tester.tap(find.text('Friendly'));
    await tester.pumpAndSettle();

    // Select "English" language
    await tester.ensureVisible(find.text('English'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    // Tap Save Changes
    final saveButton = find.widgetWithText(GestureDetector, 'Save Changes');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Persona & Configuration saved successfully'), findsOneWidget);
  });

  testWidgets('AddWebsiteDialog adds website source successfully',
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
            home: AiAgentScreen(),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Tap + Add Website
    await tester.tap(find.text('+ Add Website'));
    await tester.pumpAndSettle();

    expect(find.text('Add Website Source'), findsOneWidget);

    // Enter URL and Title
    await tester.enterText(
      find.widgetWithText(TextField, 'https://yourshop.com'),
      'https://setuops.com',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'e.g. Official Storefront'),
      'Official Store',
    );

    // Tap Add Website button
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Website'));
    await tester.pumpAndSettle();

    // Verify new source is listed
    expect(find.text('Official Store'), findsOneWidget);
    expect(find.text('https://setuops.com'), findsOneWidget);
    expect(find.text('Synced'), findsOneWidget);
  });

  testWidgets('UploadFileDialog picks file and uploads successfully',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    String? uploadedFile;
    String? uploadedTitle;
    String? uploadedSize;

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () {
                    UploadFileDialog.show(
                      ctx,
                      onUpload: (name, title, size) {
                        uploadedFile = name;
                        uploadedTitle = title;
                        uploadedSize = size;
                      },
                      customPicker: () async {
                        return FilePickerResult([
                          PlatformFile(
                            name: 'Return_Policy.pdf',
                            size: 1153433,
                          ),
                        ]);
                      },
                    );
                  },
                  child: const Text('Open Upload Dialog'),
                ),
              ),
            ),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Tap to open dialog
    await tester.tap(find.text('Open Upload Dialog'));
    await tester.pumpAndSettle();

    expect(find.text('Upload Document'), findsOneWidget);

    // Tap browse area
    await tester.tap(find.text('Tap to browse & select file'));
    await tester.pumpAndSettle();

    // Verify selected file details
    expect(find.text('Return_Policy.pdf'), findsOneWidget);
    expect(find.text('1.1 MB • Tap to change file'), findsOneWidget);
    expect(find.text('Return_Policy'), findsOneWidget);

    // Tap Upload File
    await tester.tap(find.widgetWithText(ElevatedButton, 'Upload File'));
    await tester.pumpAndSettle();

    expect(uploadedFile, 'Return_Policy.pdf');
    expect(uploadedTitle, 'Return_Policy');
    expect(uploadedSize, '1.1 MB');
  });

  testWidgets(
      'HumanHandoverView renders triggers, business hours and saves changes',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final viewModel = AiAgentViewModel();

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return MaterialApp(
            home: ChangeNotifierProvider<AiAgentViewModel>.value(
              value: viewModel,
              child: const Scaffold(
                body: HumanHandoverView(),
              ),
            ),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Verify sections and triggers
    expect(find.text('Human Handover Triggers'), findsOneWidget);
    expect(
      find.text('When customer asks to speak with a human or support agent'),
      findsOneWidget,
    );
    expect(
      find.text('When customer asks for a refund, exchange, or files a complaint'),
      findsOneWidget,
    );
    expect(find.text('Enabled'), findsNWidgets(2));

    // Verify Outside Business Hours section
    expect(find.text('Outside Business Hours Automation'), findsOneWidget);
    expect(find.text('09:00 AM'), findsOneWidget);
    expect(find.text('10:00 PM'), findsOneWidget);

    // Verify Save Changes button exists
    final saveBtn = find.widgetWithText(AuthButton, 'Save Changes');
    expect(saveBtn, findsOneWidget);

    // Tap Save Changes
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();

    expect(find.text('Handover settings saved successfully!'), findsOneWidget);
  });

  testWidgets(
      'TestSimulatorScreen renders header, initial greeting, quick prompt, and answers',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final viewModel = AiAgentViewModel();

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return MaterialApp(
            home: TestSimulatorScreen(viewModel: viewModel),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // Verify Title and Agent info
    expect(find.text('Test Simulator'), findsOneWidget);
    expect(find.text('A'), findsNWidgets(2));
    expect(find.textContaining('Professional'), findsOneWidget);

    // Verify initial AI Greeting message
    expect(
      find.text(
        'Hello! I am your AI Assistant. Ask me a question to test how I answer based on your business knowledge.',
      ),
      findsOneWidget,
    );

    // Verify quick prompts bar
    expect(find.text('What are your delivery fees?'), findsOneWidget);

    // Tap quick prompt to send message
    await tester.tap(find.text('What are your delivery fees?'));
    await tester.pump();

    // User message is in the list
    expect(find.text('What are your delivery fees?'), findsWidgets);

    // Fast-forward simulated AI thinking delay
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pumpAndSettle();

    // Verify AI replied with delivery details
    expect(find.textContaining('ডেলিভারি ফি'), findsOneWidget);
  });
}
