import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../view_models/ai_agent_view_model.dart';
import 'widgets/ai_agent_header.dart';
import 'widgets/configure_persona_view.dart';
import 'widgets/human_handover_view.dart';
import 'widgets/knowledge_base_view.dart';

class AiAgentScreen extends StatelessWidget {
  final bool showBackButton;

  const AiAgentScreen({super.key, this.showBackButton = false});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AiAgentViewModel>(
      create: (_) => locator.isRegistered<AiAgentViewModel>()
          ? locator<AiAgentViewModel>()
          : AiAgentViewModel(),
      child: _AiAgentViewContent(showBackButton: showBackButton),
    );
  }
}

class _AiAgentViewContent extends StatelessWidget {
  final bool showBackButton;

  const _AiAgentViewContent({this.showBackButton = false});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Header (Centered AI Agent title + Sub-bar + Tabs)
            AiAgentHeader(showBackButton: showBackButton),

            // Tab Content
            Expanded(
              child: IndexedStack(
                index: viewModel.selectedTabIndex,
                children: [
                  // Tab 0: Knowledge Base
                  const KnowledgeBaseView(),

                  // Tab 1: Configure & Persona
                  const ConfigurePersonaView(),

                  // Tab 2: Human Handover
                  const HumanHandoverView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
