import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/account_settings_view_model.dart';
import 'account_gradient_button.dart';

class DateTimeTabView extends StatelessWidget {
  final AccountSettingsViewModel viewModel;

  const DateTimeTabView({
    super.key,
    required this.viewModel,
  });

  void _showPickerModal({
    required BuildContext context,
    required String title,
    required List<String> items,
    required String selectedItem,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String searchQuery = '';
        return StatefulBuilder(
          builder: (modalCtx, setModalState) {
            final filteredItems = items
                .where((item) =>
                    item.toLowerCase().contains(searchQuery.toLowerCase()))
                .toList();

            return Container(
              height: 440.h,
              padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 20.h),
              decoration: BoxDecoration(
                color: const Color(0xFF091422),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                border: Border.all(color: const Color(0xFF1B324B), width: 1.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(14.h),
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  UIHelper.verticalSpace(10.h),
                  // Search Box
                  TextField(
                    onChanged: (val) => setModalState(() => searchQuery = val),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5.sp,
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      hintStyle: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: Colors.white30,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: Colors.white54,
                        size: 18.sp,
                      ),
                      filled: true,
                      fillColor: const Color(0xFF060E18),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: const BorderSide(color: Color(0xFF182D42)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: const BorderSide(color: Color(0xFF182D42)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: const BorderSide(color: Color(0xFF0C8DF8)),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(10.h),
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: filteredItems.length,
                      separatorBuilder: (_, __) => Divider(
                        color: const Color(0xFF132233),
                        height: 1,
                      ),
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        final isSelected = item == selectedItem;
                        return InkWell(
                          onTap: () {
                            onSelected(item);
                            Navigator.of(modalCtx).pop();
                          },
                          borderRadius: BorderRadius.circular(8.r),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 12.h,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.sp,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: isSelected
                                          ? const Color(0xFF00C7F2)
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: const Color(0xFF00C7F2),
                                    size: 18.sp,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSelectField({
    required BuildContext context,
    required String label,
    required bool isRequired,
    required String value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            if (isRequired) ...[
              UIHelper.horizontalSpace(2.w),
              Text(
                '*',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFFF5252),
                ),
              ),
            ],
          ],
        ),
        UIHelper.verticalSpace(6.h),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
            decoration: BoxDecoration(
              color: const Color(0xFF060E18),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF182D42),
                width: 1.r,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      color: value.startsWith('Select')
                          ? Colors.white38
                          : Colors.white,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.white70,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: const Color(0xFF152A3F), width: 1.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Regional Preferences',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              UIHelper.verticalSpace(2.h),
              Text(
                'Configure localization, timezone and language format.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              UIHelper.verticalSpace(18.h),

              // Country Dropdown
              _buildSelectField(
                context: context,
                label: 'Country',
                isRequired: true,
                value: viewModel.selectedCountry,
                onTap: () {
                  _showPickerModal(
                    context: context,
                    title: 'Select Country',
                    items: viewModel.availableCountries,
                    selectedItem: viewModel.selectedCountry,
                    onSelected: (val) => viewModel.setCountry(val),
                  );
                },
              ),
              UIHelper.verticalSpace(14.h),

              // Language Dropdown
              _buildSelectField(
                context: context,
                label: 'Language',
                isRequired: true,
                value: viewModel.selectedLanguage,
                onTap: () {
                  _showPickerModal(
                    context: context,
                    title: 'Select Language',
                    items: viewModel.availableLanguages,
                    selectedItem: viewModel.selectedLanguage,
                    onSelected: (val) => viewModel.setLanguage(val),
                  );
                },
              ),
              UIHelper.verticalSpace(14.h),

              // Timezone Dropdown
              _buildSelectField(
                context: context,
                label: 'Timezone',
                isRequired: true,
                value: viewModel.selectedTimezone,
                onTap: () {
                  _showPickerModal(
                    context: context,
                    title: 'Select Timezone',
                    items: viewModel.availableTimezones,
                    selectedItem: viewModel.selectedTimezone,
                    onSelected: (val) => viewModel.setTimezone(val),
                  );
                },
              ),
              UIHelper.verticalSpace(22.h),

              // Save Button
              Align(
                alignment: Alignment.centerRight,
                child: AccountGradientButton(
                  text: 'Save Preferences',
                  icon: Icons.check_rounded,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: const Color(0xFF0C243B),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          side: const BorderSide(
                            color: Color(0xFF00C7F2),
                            width: 0.8,
                          ),
                        ),
                        margin: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 16.h,
                        ),
                        duration: const Duration(seconds: 2),
                        content: Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline_rounded,
                              color: const Color(0xFF00E5A3),
                              size: 18.sp,
                            ),
                            UIHelper.horizontalSpace(10.w),
                            Expanded(
                              child: Text(
                                'Regional preferences saved successfully',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
