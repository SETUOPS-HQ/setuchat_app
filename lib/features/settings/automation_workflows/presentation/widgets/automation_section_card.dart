import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class AutomationSectionCard extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;

  const AutomationSectionCard({
    super.key,
    required this.title,
    required this.description,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title & Description
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF7C90A2),
            letterSpacing: 1.1,
          ),
        ),
        UIHelper.verticalSpace(3.h),
        Text(
          description,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.55),
            height: 1.35,
          ),
        ),
        UIHelper.verticalSpace(12.h),

        // Content Card Container
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: const Color(0xFF081422),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color(0xFF14273E),
              width: 0.9.r,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _buildSeparatedChildren(),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSeparatedChildren() {
    final List<Widget> result = [];
    for (int i = 0; i < children.length; i++) {
      result.add(children[i]);
      if (i < children.length - 1) {
        result.add(UIHelper.verticalSpace(14.h));
        result.add(
          Container(
            height: 0.8.h,
            color: const Color(0xFF102134),
          ),
        );
        result.add(UIHelper.verticalSpace(14.h));
      }
    }
    return result;
  }
}
