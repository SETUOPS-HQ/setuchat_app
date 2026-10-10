import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'general_section_card.dart';

class OperatingScheduleCard extends StatelessWidget {
  final GeneralPreferencesViewModel viewModel;

  const OperatingScheduleCard({
    super.key,
    required this.viewModel,
  });

  Future<void> _pickTime(
    BuildContext context, {
    required TimeOfDay initialTime,
    required ValueChanged<TimeOfDay> onSelected,
  }) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00C7F2),
              surface: Color(0xFF0B1B2C),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      onSelected(picked);
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return GeneralSectionCard(
      title: 'OPERATING SCHEDULE',
      description:
          'Set your customer support hours to drive automated away responses.',
      children: [
        // 1. Working Days
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Working Days',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(2.h),
            Text(
              'Days of the week when human agents actively handle conversations.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.55),
                height: 1.35,
              ),
            ),
            UIHelper.verticalSpace(10.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: viewModel.allWeekDays.map((day) {
                final isSelected = viewModel.selectedWorkingDays.contains(day);
                return GestureDetector(
                  onTap: () => viewModel.toggleWorkingDay(day),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF0C8DF8)
                          : const Color(0xFF060E18),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF00C7F2)
                            : const Color(0xFF162B40),
                        width: 0.8.r,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: const Color(0xFF0C8DF8)
                                    .withValues(alpha: 0.35),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      day,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? Colors.white : Colors.white60,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),

        // 2. Daily Business Hours
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Business Hours',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(2.h),
            Text(
              'Live operating hours in local time. Messages outside this window trigger away replies.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.55),
                height: 1.35,
              ),
            ),
            UIHelper.verticalSpace(10.h),
            Row(
              children: [
                Expanded(
                  child: _buildTimeBox(
                    context,
                    time: _formatTimeOfDay(viewModel.businessHoursStart),
                    onTap: () => _pickTime(
                      context,
                      initialTime: viewModel.businessHoursStart,
                      onSelected: viewModel.setBusinessHoursStart,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    'to',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white60,
                    ),
                  ),
                ),
                Expanded(
                  child: _buildTimeBox(
                    context,
                    time: _formatTimeOfDay(viewModel.businessHoursEnd),
                    onTap: () => _pickTime(
                      context,
                      initialTime: viewModel.businessHoursEnd,
                      onSelected: viewModel.setBusinessHoursEnd,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeBox(
    BuildContext context, {
    required String time,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
        decoration: BoxDecoration(
          color: const Color(0xFF060E18),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: const Color(0xFF162B40),
            width: 0.8.r,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              time,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Icon(
              Icons.access_time_rounded,
              size: 15.sp,
              color: const Color(0xFF00C7F2),
            ),
          ],
        ),
      ),
    );
  }
}
