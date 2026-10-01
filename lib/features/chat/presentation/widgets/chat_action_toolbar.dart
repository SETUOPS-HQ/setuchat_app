import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';

class ChatActionToolbar extends StatelessWidget {
  final VoidCallback? onBookTap;
  final VoidCallback? onAssignTap;
  final VoidCallback? onTagsTap;
  final VoidCallback? onCustomerDetailsTap;
  final int tagCount;
  final bool isAppointment;

  const ChatActionToolbar({
    super.key,
    this.onBookTap,
    this.onAssignTap,
    this.onTagsTap,
    this.onCustomerDetailsTap,
    this.tagCount = 3,
    this.isAppointment = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xFF071421),
        border: Border(
          bottom: BorderSide(color: const Color(0xFF0F263C), width: 1.r),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Order / Book Button (Green border & shopping bag / calendar icon)
            _buildOrderOrBookButton(),

            UIHelper.horizontalSpace(8.w),

            // 2. Assign Button (Person add icon + Assign text)
            _buildAssignButton(),

            UIHelper.horizontalSpace(8.w),

            // 3. Tags Button (Tag icon + Tags text + blue count badge)
            _buildTagsButton(),

            UIHelper.horizontalSpace(8.w),

            // 4. Customer Info Button (Person icon + Customer Info text)
            _buildCustomerIntelligenceButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderOrBookButton() {
    final label = isAppointment ? 'Book' : 'Order';
    final icon = isAppointment
        ? Icons.event_available_rounded
        : Icons.shopping_bag_outlined;

    return GestureDetector(
      onTap: onBookTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 32.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: const Color(0xFF062319),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: const Color(0xFF00E676).withValues(alpha: 0.2),
            width: 1.r,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: const Color(0xFF00E676),
              size: 15.sp,
            ),
            UIHelper.horizontalSpace(5.w),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF00E676),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignButton() {
    return GestureDetector(
      onTap: onAssignTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 32.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0C1B2B),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFF1E3A5A), width: 1.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_add_alt_1_rounded,
              color: Colors.white.withValues(alpha: 0.9),
              size: 15.sp,
            ),
            UIHelper.horizontalSpace(5.w),
            Text(
              'Assign',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTagsButton() {
    return GestureDetector(
      onTap: onTagsTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 32.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0C1B2B),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFF1E3A5A), width: 1.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_offer_outlined,
              color: Colors.white.withValues(alpha: 0.9),
              size: 14.sp,
            ),
            UIHelper.horizontalSpace(5.w),
            Text(
              'Tags',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            if (tagCount > 0) ...[
              UIHelper.horizontalSpace(5.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.2.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF0091FF),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  '$tagCount',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 8.5.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerIntelligenceButton() {
    return GestureDetector(
      onTap: onCustomerDetailsTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 32.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0C1B2B),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFF1E3A5A), width: 1.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_outline_rounded,
              color: Colors.white.withValues(alpha: 0.9),
              size: 15.sp,
            ),
            UIHelper.horizontalSpace(5.w),
            Text(
              'Customer Info',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
