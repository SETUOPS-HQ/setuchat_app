import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../auth/widgets/auth_button.dart';
import '../../view_models/ai_agent_view_model.dart';

class ConfigurePersonaView extends StatefulWidget {
  const ConfigurePersonaView({super.key});

  @override
  State<ConfigurePersonaView> createState() => _ConfigurePersonaViewState();
}

class _ConfigurePersonaViewState extends State<ConfigurePersonaView> {
  late final TextEditingController _nameController;
  late final TextEditingController _greetingController;
  late final TextEditingController _rulesController;

  final List<Map<String, String>> _tones = [
    {'title': 'Friendly', 'desc': 'Welcoming, polite, and warm tone'},
    {'title': 'Professional', 'desc': 'Clear, concise, and business-focused'},
    {'title': 'Neutral', 'desc': 'Objective and balanced tone'},
    {'title': 'Casual', 'desc': 'Relaxed and conversational tone'},
  ];

  final List<Map<String, String>> _languages = [
    {
      'title': 'বাংলা (Bangla) - Default',
      'desc': 'Authentic Bengali script with respectful আপনি / আপনার',
    },
    {
      'title': 'English',
      'desc': 'Clear, professional English; adaptively switches to Bengali',
    },
    {
      'title': 'Adaptive Auto-Detect',
      'desc': "Direct 1:1 mirroring of customer's input language",
    },
  ];

  @override
  void initState() {
    super.initState();
    final vm = context.read<AiAgentViewModel>();
    _nameController = TextEditingController(text: vm.agentName);
    _greetingController = TextEditingController(text: vm.welcomeGreeting);
    _rulesController = TextEditingController(text: vm.storeRulesInstructions);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _greetingController.dispose();
    _rulesController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final vm = context.read<AiAgentViewModel>();
    final success = await vm.saveChanges(
      name: _nameController.text.trim(),
      greeting: _greetingController.text.trim(),
      storeRules: _rulesController.text.trim(),
    );

    if (mounted && success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF00E676),
                size: 20,
              ),
              SizedBox(width: 10.w),
              const Expanded(
                child: Text(
                  'Persona & Configuration saved successfully',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF0D1924),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 110.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Agent Identity & Tone Card
          _buildIdentityCard(context, viewModel),

          UIHelper.verticalSpace(16.h),

          // 2. Store Rules & Business Instructions Card
          _buildRulesCard(context, viewModel),

          UIHelper.verticalSpace(20.h),

          // 3. Save Changes Button (Full-width styled like Sign in / Sign up)
          AuthButton(
            text: 'Save Changes',
            isLoading: viewModel.isSaving,
            onTap: _handleSave,
          ),

          UIHelper.verticalSpace(36.h),
        ],
      ),
    );
  }

  Widget _buildIdentityCard(BuildContext context, AiAgentViewModel viewModel) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1924),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Agent Identity & Tone',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(14.h),

          // Agent Name
          Text(
            'Agent Name',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF051017),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: TextField(
              controller: _nameController,
              onChanged: (val) {
                viewModel.updateAgentName(val);
              },
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'e.g. Assistant1',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),

          UIHelper.verticalSpace(16.h),

          // Tone of Voice
          Text(
            'Tone of Voice',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          _buildToneGrid(context, viewModel),

          UIHelper.verticalSpace(16.h),

          // Primary / Default Language
          Text(
            'Primary / Default Language',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(3.h),
          Text(
            'AI will initiate conversations, greetings, and short inquiries in this language, adaptively switching when a customer writes in another language.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.55),
              height: 1.35,
            ),
          ),
          UIHelper.verticalSpace(10.h),
          _buildLanguageList(context, viewModel),

          UIHelper.verticalSpace(16.h),

          // Welcome Greeting
          Text(
            'Welcome Greeting',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF051017),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: TextField(
              controller: _greetingController,
              maxLines: 2,
              minLines: 1,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
                height: 1.3,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText:
                    'Hello! Welcome to our store. How can I help you today?',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToneGrid(BuildContext context, AiAgentViewModel viewModel) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double itemWidth = (constraints.maxWidth - 10.w) / 2;

        return Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: _tones.map((tone) {
            final isSelected = viewModel.toneOfVoice == tone['title'];

            return GestureDetector(
              onTap: () {
                viewModel.updateTone(tone['title']!);
              },
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: itemWidth,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF0C8DF8).withValues(alpha: 0.12)
                      : const Color(0xFF051017),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF0C8DF8)
                        : Colors.white.withValues(alpha: 0.1),
                    width: isSelected ? 1.5 : 1.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tone['title']!,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? AppColors.c0C8DF8 : Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(3.h),
                    Text(
                      tone['desc']!,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white.withValues(alpha: 0.55),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildLanguageList(BuildContext context, AiAgentViewModel viewModel) {
    return Column(
      children: _languages.map((lang) {
        final isSelected = viewModel.primaryLanguage == lang['title'];

        return GestureDetector(
          onTap: () {
            viewModel.updateLanguage(lang['title']!);
          },
          behavior: HitTestBehavior.opaque,
          child: Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF0C8DF8).withValues(alpha: 0.12)
                  : const Color(0xFF051017),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF0C8DF8)
                    : Colors.white.withValues(alpha: 0.1),
                width: isSelected ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  width: 16.r,
                  height: 16.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.c0C8DF8
                          : Colors.white.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: isSelected
                      ? Container(
                          width: 8.r,
                          height: 8.r,
                          decoration: const BoxDecoration(
                            color: AppColors.c0C8DF8,
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
                UIHelper.horizontalSpace(10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang['title']!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppColors.c0C8DF8 : Colors.white,
                        ),
                      ),
                      UIHelper.verticalSpace(2.h),
                      Text(
                        lang['desc']!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          color: Colors.white.withValues(alpha: 0.55),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRulesCard(BuildContext context, AiAgentViewModel viewModel) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1924),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Store Rules & Business Instructions',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'Describe your delivery fees, return policies, accepted payment methods, and business hours in plain English or Bangla.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.55),
              height: 1.4,
            ),
          ),
          UIHelper.verticalSpace(14.h),

          // Multi-line editor container
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF051017),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: TextField(
              controller: _rulesController,
              minLines: 7,
              maxLines: 15,
              keyboardType: TextInputType.multiline,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.9),
                height: 1.45,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText:
                    'Enter your store policies, guidelines, and instructions here...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
