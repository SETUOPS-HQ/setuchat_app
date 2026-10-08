import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/customer_model.dart';

class CustomerCard extends StatelessWidget {
  final CustomerModel customer;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CustomerCard({
    super.key,
    required this.customer,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  Color _getVipTierColor(VipTier tier) {
    switch (tier) {
      case VipTier.platinum:
        return const Color(0xFF00B4FF);
      case VipTier.gold:
        return const Color(0xFFFFB020);
      case VipTier.silver:
        return const Color(0xFFCBD5E1);
      case VipTier.standard:
        return const Color(0xFF94A3B8);
    }
  }

  Color _getVipTierBg(VipTier tier) {
    switch (tier) {
      case VipTier.platinum:
        return const Color(0xFF09283E);
      case VipTier.gold:
        return const Color(0xFF2E2009);
      case VipTier.silver:
        return const Color(0xFF1E2836);
      case VipTier.standard:
        return const Color(0xFF11202E);
    }
  }

  Color _getVipTierBorder(VipTier tier) {
    switch (tier) {
      case VipTier.platinum:
        return const Color(0xFF0F5382);
      case VipTier.gold:
        return const Color(0xFF5A410F);
      case VipTier.silver:
        return const Color(0xFF334155);
      case VipTier.standard:
        return const Color(0xFF1B3248);
    }
  }

  IconData _getChannelIcon(CustomerChannel channel) {
    switch (channel) {
      case CustomerChannel.facebook:
        return Icons.share_rounded;
      case CustomerChannel.webChat:
      case CustomerChannel.webWidget:
        return Icons.language_rounded;
      case CustomerChannel.whatsApp:
        return Icons.chat_rounded;
      case CustomerChannel.instagram:
        return Icons.camera_alt_outlined;
    }
  }

  Color _getChannelColor(CustomerChannel channel) {
    switch (channel) {
      case CustomerChannel.facebook:
        return const Color(0xFF1877F2);
      case CustomerChannel.webChat:
      case CustomerChannel.webWidget:
        return const Color(0xFF00B4FF);
      case CustomerChannel.whatsApp:
        return const Color(0xFF25D366);
      case CustomerChannel.instagram:
        return const Color(0xFFE4405F);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vipColor = _getVipTierColor(customer.vipTier);
    final vipBg = _getVipTierBg(customer.vipTier);
    final vipBorder = _getVipTierBorder(customer.vipTier);
    final channelColor = _getChannelColor(customer.channel);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onView,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: const Color(0xFF0A1522),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: const Color(0xFF172B40),
              width: 1.r,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Row: Avatar + Name & ID + VIP Tier badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar Circle
              Container(
                width: 38.r,
                height: 38.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E2338),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF1C446C),
                    width: 1.r,
                  ),
                ),
                child: Text(
                  customer.name.isNotEmpty
                      ? customer.name[0].toUpperCase()
                      : 'C',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF00B4FF),
                  ),
                ),
              ),
              UIHelper.horizontalSpace(10.w),

              // Name and ID
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(1.h),
                    Text(
                      customer.identifier,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white.withValues(alpha: 0.50),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.horizontalSpace(8.w),

              // VIP Tier Badge
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.5.h),
                decoration: BoxDecoration(
                  color: vipBg,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: vipBorder,
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  customer.vipTier.label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w600,
                    color: vipColor,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          // 2. Middle Row: Channel, Conversations count & Last Active
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: const Color(0xFF07121E),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: const Color(0xFF142639),
                width: 0.8.r,
              ),
            ),
            child: Row(
              children: [
                // Channel
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getChannelIcon(customer.channel),
                      color: channelColor,
                      size: 13.5.sp,
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      customer.channel.label,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.90),
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Conversations
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: const Color(0xFF00B4FF),
                      size: 13.sp,
                    ),
                    UIHelper.horizontalSpace(4.w),
                    Text(
                      '${customer.conversationCount}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Last Active
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      color: Colors.white.withValues(alpha: 0.45),
                      size: 13.sp,
                    ),
                    UIHelper.horizontalSpace(4.w),
                    Text(
                      customer.lastActive,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 3. Tags Section (If any tags exist)
          if (customer.tags.isNotEmpty) ...[
            UIHelper.verticalSpace(10.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 5.h,
              children: customer.tags.map((tag) {
                return Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0C243B),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: const Color(0xFF163F66),
                      width: 0.8.r,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.label_outline_rounded,
                        color: const Color(0xFF00B4FF),
                        size: 11.sp,
                      ),
                      UIHelper.horizontalSpace(4.w),
                      Text(
                        tag,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF7DD3FC),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],

          UIHelper.verticalSpace(10.h),
          const Divider(color: Color(0xFF132435), height: 1),
          UIHelper.verticalSpace(6.h),

          // 4. Action buttons: View 👁, Edit ✏️, Delete 🗑️
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // View Details
              IconButton(
                onPressed: onView,
                icon: Icon(
                  Icons.visibility_outlined,
                  color: Colors.white.withValues(alpha: 0.70),
                  size: 18.sp,
                ),
                tooltip: 'View Details',
                constraints: const BoxConstraints(),
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              ),
              UIHelper.horizontalSpace(4.w),

              // Edit Customer
              IconButton(
                onPressed: onEdit,
                icon: Icon(
                  Icons.edit_outlined,
                  color: const Color(0xFF00B4FF),
                  size: 18.sp,
                ),
                tooltip: 'Edit Customer',
                constraints: const BoxConstraints(),
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              ),
              UIHelper.horizontalSpace(4.w),

              // Delete Customer
              IconButton(
                onPressed: onDelete,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: const Color(0xFFFF5252),
                  size: 18.sp,
                ),
                tooltip: 'Delete Customer',
                constraints: const BoxConstraints(),
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
);
  }
}
