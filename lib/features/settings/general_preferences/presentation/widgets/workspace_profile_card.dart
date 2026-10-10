import 'package:flutter/material.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'general_dropdown_field.dart';
import 'general_section_card.dart';
import 'general_text_field.dart';

class WorkspaceProfileCard extends StatelessWidget {
  final GeneralPreferencesViewModel viewModel;

  const WorkspaceProfileCard({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return GeneralSectionCard(
      title: 'WORKSPACE PROFILE',
      description:
          'Your organization details, public brand identity, and custom domain.',
      children: [
        // 1. Company Legal Name
        GeneralTextField(
          label: 'Company Legal Name',
          subtitle:
              'Official organization or business entity name registered on your account.',
          initialValue: viewModel.companyLegalName,
          onChanged: viewModel.setCompanyLegalName,
        ),

        // 2. Brand Display Name
        GeneralTextField(
          label: 'Brand Display Name',
          subtitle:
              'Public name displayed to customers in WebChat, WhatsApp, and chat headers.',
          initialValue: viewModel.brandDisplayName,
          onChanged: viewModel.setBrandDisplayName,
        ),

        // 3. Custom Domain / Host
        GeneralTextField(
          label: 'Custom Domain / Host',
          subtitle:
              'Domain used for public webchat embeds and webhook callback routing.',
          initialValue: viewModel.customDomain,
          hintText: 'e.g. chat.yourbrand.com',
          onChanged: viewModel.setCustomDomain,
        ),

        // 4. Industry Category Dropdown
        GeneralDropdownField(
          label: 'Industry Category',
          subtitle:
              'Helps optimize AI prompt phrasing, greetings, and e-commerce templates.',
          value: viewModel.industryCategory,
          items: viewModel.industryOptions,
          onChanged: (val) {
            if (val != null) viewModel.setIndustryCategory(val);
          },
        ),
      ],
    );
  }
}
