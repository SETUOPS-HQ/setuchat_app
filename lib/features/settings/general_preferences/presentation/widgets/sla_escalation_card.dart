import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'general_section_card.dart';

class SlaEscalationCard extends StatelessWidget {
  final GeneralPreferencesViewModel viewModel;

  const SlaEscalationCard({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return GeneralSectionCard(
      title: 'SLA & ESCALATION TARGETS',
      description:
          'Configure target response thresholds for agent responsiveness and supervisor escalation.',
      children: [
        // 1. Target Response SLA
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Target Response SLA',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      UIHelper.verticalSpace(2.h),
                      Text(
                        'Expected first-response time. Chats exceeding this target display a yellow timer warning.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.55),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildNumberInput(
                  value: viewModel.targetResponseMinutes.toString(),
                  unit: 'm',
                  onChanged: (val) {
                    final m = int.tryParse(val) ?? 0;
                    viewModel.setTargetResponseSLA(
                      m,
                      viewModel.targetResponseSeconds,
                    );
                  },
                ),
                UIHelper.horizontalSpace(12.w),
                _buildNumberInput(
                  value: viewModel.targetResponseSeconds.toString(),
                  unit: 's',
                  onChanged: (val) {
                    final s = int.tryParse(val) ?? 0;
                    viewModel.setTargetResponseSLA(
                      viewModel.targetResponseMinutes,
                      s,
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        // 2. Critical Breach Threshold
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Critical Breach Threshold',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      UIHelper.verticalSpace(2.h),
                      Text(
                        'Emergency threshold that fires audible alert and red pulse notification to team leads.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.55),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildNumberInput(
                  value: viewModel.criticalBreachMinutes.toString(),
                  unit: 'm',
                  onChanged: (val) {
                    final m = int.tryParse(val) ?? 0;
                    viewModel.setCriticalBreachThreshold(
                      m,
                      viewModel.criticalBreachSeconds,
                    );
                  },
                ),
                UIHelper.horizontalSpace(12.w),
                _buildNumberInput(
                  value: viewModel.criticalBreachSeconds.toString(),
                  unit: 's',
                  onChanged: (val) {
                    final s = int.tryParse(val) ?? 0;
                    viewModel.setCriticalBreachThreshold(
                      viewModel.criticalBreachMinutes,
                      s,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNumberInput({
    required String value,
    required String unit,
    required ValueChanged<String> onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 52.w,
          height: 38.h,
          decoration: BoxDecoration(
            color: const Color(0xFF060E18),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: const Color(0xFF162B40),
              width: 0.8.r,
            ),
          ),
          child: TextFormField(
            initialValue: value,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: onChanged,
          ),
        ),
        UIHelper.horizontalSpace(6.w),
        Text(
          unit,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white60,
          ),
        ),
      ],
    );
  }
}
