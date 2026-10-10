import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'general_dropdown_field.dart';
import 'general_section_card.dart';

class LocalizationCard extends StatelessWidget {
  final GeneralPreferencesViewModel viewModel;

  const LocalizationCard({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return GeneralSectionCard(
      title: 'LOCALIZATION & REGIONAL FORMATS',
      description:
          'Configure your primary default language, billing currency, and symbol displayed on products, orders, and AI messages.',
      children: [
        // 1. Default AI Language Dropdown
        GeneralDropdownField(
          label: 'Default AI Language',
          subtitle:
              'AI will initiate conversations, greetings, and short inquiries in this language, adaptively switching when a customer writes in another language.',
          value: viewModel.defaultAiLanguage,
          items: viewModel.aiLanguageOptions,
          onChanged: (val) {
            if (val != null) viewModel.setDefaultAiLanguage(val);
          },
        ),

        // 2. Default Currency Dropdown
        GeneralDropdownField(
          label: 'Default Currency',
          subtitle:
              'Base currency used across products, AI catalog recommendations, and order checkout.',
          value: viewModel.defaultCurrency,
          items: viewModel.currencyOptions,
          onChanged: (val) {
            if (val != null) viewModel.setDefaultCurrency(val);
          },
        ),

        // 3. Currency Symbol Field with Live Preview Badge
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Currency Symbol',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(2.h),
            Text(
              'Prefix or symbol used in pricing formats (e.g. \$, ৳, €, £, ₹).',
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
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF060E18),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: const Color(0xFF162B40),
                        width: 0.8.r,
                      ),
                    ),
                    child: TextFormField(
                      initialValue: viewModel.currencySymbol,
                      onChanged: viewModel.setCurrencySymbol,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
                UIHelper.horizontalSpace(12.w),
                Expanded(
                  flex: 5,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0C1D2E),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: const Color(0xFF1A3958),
                        width: 0.8.r,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Preview: ${viewModel.currencySymbol}1,250.00',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00C7F2),
                        ),
                      ),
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
}
