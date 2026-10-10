import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/team_member_model.dart';
import '../../view_models/team_management_view_model.dart';

class TeamMemberCard extends StatelessWidget {
  final TeamMemberModel member;
  final TeamManagementViewModel viewModel;

  const TeamMemberCard({
    super.key,
    required this.member,
    required this.viewModel,
  });

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0A1524),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1B3552), width: 1),
        ),
        title: Text(
          'Remove Member',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "${member.name}" from your team?',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white70,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                color: Colors.white60,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              viewModel.removeMember(member.id);
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4848),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Remove',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF091422),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF152A3F),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Row: Avatar + Name/Email + 3-Dots Action Menu
          Row(
            children: [
              // Avatar with Online dot
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 44.r,
                    height: 44.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1C2C),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF1E3852),
                        width: 1.2.r,
                      ),
                    ),
                    child: Text(
                      member.avatarLetter,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (member.isOnline)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 12.r,
                        height: 12.r,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5A3),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF091422),
                            width: 2.r,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              UIHelper.horizontalSpace(12.w),

              // Name & Email
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(1.h),
                    Text(
                      member.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        color: Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ],
                ),
              ),

              // 3-dots actions menu
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: Colors.white60,
                  size: 20.sp,
                ),
                color: const Color(0xFF0E1A29),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: const BorderSide(color: Color(0xFF1F3852), width: 1),
                ),
                onSelected: (value) {
                  if (value == 'remove') {
                    _showDeleteConfirmation(context);
                  } else if (value == 'toggle_status') {
                    final nextStatus = member.status == TeamMemberStatus.active
                        ? TeamMemberStatus.retired
                        : TeamMemberStatus.active;
                    viewModel.updateMemberStatus(member.id, nextStatus);
                  }
                },
                itemBuilder: (ctx) => [
                  PopupMenuItem(
                    value: 'toggle_status',
                    height: 38.h,
                    child: Row(
                      children: [
                        Icon(
                          member.status == TeamMemberStatus.active
                              ? Icons.pause_circle_outline_rounded
                              : Icons.play_circle_outline_rounded,
                          color: const Color(0xFF00C7F2),
                          size: 16.sp,
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Text(
                          member.status == TeamMemberStatus.active
                              ? 'Deactivate'
                              : 'Activate',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.5.sp,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'remove',
                    height: 38.h,
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          color: const Color(0xFFFF5252),
                          size: 16.sp,
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Text(
                          'Remove Member',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.5.sp,
                            color: const Color(0xFFFF5252),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFF132233), height: 1.r),

          UIHelper.verticalSpace(10.h),

          // 2. Metadata Chips Row: Department | Role | Assigned Chats | Status
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Department Pill
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1A29),
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: const Color(0xFF1E3852),
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  member.department,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              // Role Pill
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF132233),
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: const Color(0xFF1E3752),
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  member.role.label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF90A8C0),
                  ),
                ),
              ),

              // Assigned Chats
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1724),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: Colors.white54,
                      size: 12.sp,
                    ),
                    UIHelper.horizontalSpace(4.w),
                    Text(
                      '${member.assignedChats}/${member.maxChats}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              // Online / Status dot
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      color: member.isOnline
                          ? const Color(0xFF00C7F2)
                          : Colors.white30,
                      shape: BoxShape.circle,
                    ),
                  ),
                  UIHelper.horizontalSpace(5.w),
                  Text(
                    member.isOnline ? 'Online' : 'Offline',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      color: member.isOnline
                          ? const Color(0xFF00C7F2)
                          : Colors.white38,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
