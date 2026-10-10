import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/general_preferences/models/business_model_archetype.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class BusinessArchetypeCard extends StatelessWidget {
  final BusinessModelArchetype archetype;
  final bool isSelected;
  final VoidCallback onTap;

  const BusinessArchetypeCard({
    super.key,
    required this.archetype,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final IconData icon = _getIconForArchetype(archetype);
    final Color badgeColor = _getBadgeColor(archetype);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0B1F33) : const Color(0xFF071321),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00C7F2)
                : const Color(0xFF14273E),
            width: isSelected ? 1.4.r : 0.8.r,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: const Color(0xFF00C7F2).withValues(alpha: 0.18),
                blurRadius: 14,
                offset: const Offset(0, 4),
              )
            else
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Icon + Badge + Radio Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(7.r),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF00C7F2).withValues(alpha: 0.15)
                            : const Color(0xFF0E1E2E),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Icon(
                        icon,
                        size: 18.sp,
                        color: isSelected
                            ? const Color(0xFF00C7F2)
                            : Colors.white70,
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: badgeColor.withValues(alpha: 0.6),
                          width: 0.7.r,
                        ),
                      ),
                      child: Text(
                        archetype.badge,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w700,
                          color: badgeColor,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked,
                  color: isSelected
                      ? const Color(0xFF00C7F2)
                      : Colors.white24,
                  size: 20.sp,
                ),
              ],
            ),

            UIHelper.verticalSpace(10.h),

            // Title
            Text(
              archetype.title,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14.5.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),

            UIHelper.verticalSpace(4.h),

            // Description
            Text(
              archetype.description,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white60,
                height: 1.4,
              ),
            ),

            UIHelper.verticalSpace(10.h),

            // Footer features tag
            Text(
              archetype.footerText,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? const Color(0xFF00C7F2).withValues(alpha: 0.85)
                    : Colors.white38,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForArchetype(BusinessModelArchetype archetype) {
    switch (archetype) {
      case BusinessModelArchetype.physicalRetail:
        return Icons.shopping_bag_outlined;
      case BusinessModelArchetype.servicesAppointments:
        return Icons.calendar_month_outlined;
      case BusinessModelArchetype.hybridOperations:
        return Icons.layers_outlined;
    }
  }

  Color _getBadgeColor(BusinessModelArchetype archetype) {
    switch (archetype) {
      case BusinessModelArchetype.physicalRetail:
        return const Color(0xFF00C7F2);
      case BusinessModelArchetype.servicesAppointments:
        return const Color(0xFF8B5CF6);
      case BusinessModelArchetype.hybridOperations:
        return const Color(0xFF00E5A3);
    }
  }
}
