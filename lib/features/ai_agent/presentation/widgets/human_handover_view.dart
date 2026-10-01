import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../auth/widgets/auth_button.dart';
import '../../view_models/ai_agent_view_model.dart';

class HumanHandoverView extends StatefulWidget {
  const HumanHandoverView({super.key});

  @override
  State<HumanHandoverView> createState() => _HumanHandoverViewState();
}

class _HumanHandoverViewState extends State<HumanHandoverView> {
  late final TextEditingController _additionalConditionsController;
  late final TextEditingController _handoverMessageController;
  late final TextEditingController _awayMessageController;

  @override
  void initState() {
    super.initState();
    final vm = context.read<AiAgentViewModel>();
    _additionalConditionsController = TextEditingController(
      text: vm.additionalConditions,
    );
    _handoverMessageController = TextEditingController(
      text: vm.handoverMessage,
    );
    _awayMessageController = TextEditingController(text: vm.awayMessage);
  }

  @override
  void dispose() {
    _additionalConditionsController.dispose();
    _handoverMessageController.dispose();
    _awayMessageController.dispose();
    super.dispose();
  }

  Future<void> _pickTime({
    required BuildContext context,
    required String currentTimeStr,
    required Function(String formatted) onPicked,
  }) async {
    TimeOfDay initialTime = const TimeOfDay(hour: 9, minute: 0);
    try {
      final parsed = DateFormat('hh:mm a').parse(currentTimeStr);
      initialTime = TimeOfDay(hour: parsed.hour, minute: parsed.minute);
    } catch (_) {}

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.c0C8DF8,
              onPrimary: Colors.white,
              surface: Color(0xFF0D1924),
              onSurface: Colors.white,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: const Color(0xFF0D1924),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );

    if (picked != null) {
      final now = DateTime.now();
      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      final formatted = DateFormat('hh:mm a').format(dt);
      onPicked(formatted);
    }
  }

  Future<void> _handleSave() async {
    final vm = context.read<AiAgentViewModel>();
    FocusScope.of(context).unfocus();

    final success = await vm.saveHumanHandoverSettings(
      additionalConditions: _additionalConditionsController.text.trim(),
      handoverMessage: _handoverMessageController.text.trim(),
      awayMessage: _awayMessageController.text.trim(),
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: const Color(0xFF00E676),
                size: 18.sp,
              ),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: Text(
                  'Handover settings saved successfully!',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF0D1924),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 112.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Human Handover Triggers Card
          _buildTriggersCard(context, viewModel),

          UIHelper.verticalSpace(16.h),

          // 2. Outside Business Hours Automation Card
          _buildOutsideHoursCard(context, viewModel),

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

  Widget _buildTriggersCard(BuildContext context, AiAgentViewModel viewModel) {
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
            'Human Handover Triggers',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'When a customer triggers one of these conditions, the conversation is routed directly to your support team in the Inbox.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.55),
              height: 1.4,
            ),
          ),
          UIHelper.verticalSpace(14.h),

          // Trigger Item 1: Speak with human or support agent
          _buildTriggerRow(
            title: 'When customer asks to speak with a human or support agent',
            isEnabled: viewModel.askHumanSupportEnabled,
            onTap: () => viewModel.toggleAskHumanSupport(),
          ),

          UIHelper.verticalSpace(10.h),

          // Trigger Item 2: Refund, exchange or files a complaint
          _buildTriggerRow(
            title:
                'When customer asks for a refund, exchange, or files a complaint',
            isEnabled: viewModel.complaintRefundEnabled,
            onTap: () => viewModel.toggleComplaintRefund(),
          ),

          UIHelper.verticalSpace(16.h),

          // Additional Handover Conditions
          Text(
            'Additional Handover Conditions',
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
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: TextField(
              controller: _additionalConditionsController,
              scrollPadding: EdgeInsets.only(bottom: 90.h, top: 20.h),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText:
                    'e.g. When customer asks for wholesale bulk discounts',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),

          UIHelper.verticalSpace(16.h),

          // Handover Message
          Text(
            'Handover Message',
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
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: TextField(
              controller: _handoverMessageController,
              scrollPadding: EdgeInsets.only(bottom: 90.h, top: 20.h),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Just a moment, getting a human for you...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriggerRow({
    required String title,
    required bool isEnabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: const Color(0xFF051017),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isEnabled
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w500,
                  color: isEnabled
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.5),
                  height: 1.35,
                ),
              ),
            ),
            UIHelper.horizontalSpace(10.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: isEnabled
                    ? const Color(0xFF00E676).withValues(alpha: 0.12)
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                isEnabled ? 'Enabled' : 'Disabled',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w600,
                  color: isEnabled
                      ? const Color(0xFF00E676)
                      : Colors.white.withValues(alpha: 0.4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOutsideHoursCard(
    BuildContext context,
    AiAgentViewModel viewModel,
  ) {
    final isAutomated = viewModel.outsideHoursAutomationEnabled;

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
          // Header with checkbox
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Outside Business Hours Automation',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(4.h),
                    Text(
                      'Automated reply when your human team is off duty',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ],
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              // Square checkbox matching the design
              GestureDetector(
                onTap: () => viewModel.toggleOutsideHoursAutomation(),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 22.r,
                  height: 22.r,
                  decoration: BoxDecoration(
                    color: isAutomated ? AppColors.c0C8DF8 : Colors.transparent,
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: isAutomated
                          ? AppColors.c0C8DF8
                          : Colors.white.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: isAutomated
                      ? Icon(
                          Icons.check_rounded,
                          size: 15.sp,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          // Business Hours: Start & End Row
          Row(
            children: [
              // Start Time
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Business Hours Start',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    GestureDetector(
                      onTap: () {
                        _pickTime(
                          context: context,
                          currentTimeStr: viewModel.businessHoursStart,
                          onPicked: (time) {
                            viewModel.updateBusinessHoursStart(time);
                          },
                        );
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF051017),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              viewModel.businessHoursStart,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            Icon(
                              Icons.access_time_rounded,
                              size: 18.sp,
                              color: Colors.white.withValues(alpha: 0.6),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.horizontalSpace(12.w),

              // End Time
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Business Hours End',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    GestureDetector(
                      onTap: () {
                        _pickTime(
                          context: context,
                          currentTimeStr: viewModel.businessHoursEnd,
                          onPicked: (time) {
                            viewModel.updateBusinessHoursEnd(time);
                          },
                        );
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF051017),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              viewModel.businessHoursEnd,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            Icon(
                              Icons.access_time_rounded,
                              size: 18.sp,
                              color: Colors.white.withValues(alpha: 0.6),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          // Away Message
          Text(
            'Away Message',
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
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: TextField(
              controller: _awayMessageController,
              minLines: 3,
              maxLines: 6,
              keyboardType: TextInputType.multiline,
              scrollPadding: EdgeInsets.only(bottom: 90.h, top: 20.h),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                color: Colors.white.withValues(alpha: 0.9),
                height: 1.4,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText:
                    'Thank you for your message! Our support team is currently busy...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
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
