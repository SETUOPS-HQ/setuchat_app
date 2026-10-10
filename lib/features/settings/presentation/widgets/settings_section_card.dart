import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';

class SettingsSectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool isDestructive;

  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.children,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title Header
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 8.h),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: isDestructive
                  ? const Color(0xFFFF5252).withValues(alpha: 0.8)
                  : const Color(0xFF00C7F2).withValues(alpha: 0.8),
              letterSpacing: 0.8,
            ),
          ),
        ),

        // Section Container Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF091422),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isDestructive
                  ? const Color(0xFF38161D)
                  : const Color(0xFF15273C),
              width: 1.r,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1)
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 62.w,
                    endIndent: 14.w,
                    color: const Color(0xFF142436),
                  ),
              ],
            ],
          ),
        ),

        UIHelper.verticalSpace(18.h),
      ],
    );
  }
}
