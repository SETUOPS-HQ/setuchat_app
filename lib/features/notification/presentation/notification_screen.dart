import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/notification_view_model.dart';
import 'widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<NotificationViewModel>(
      create: (_) => locator.isRegistered<NotificationViewModel>()
          ? locator<NotificationViewModel>()
          : NotificationViewModel(),
      child: const _NotificationViewContent(),
    );
  }
}

class _NotificationViewContent extends StatelessWidget {
  const _NotificationViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NotificationViewModel>();
    final items = viewModel.filteredNotifications;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Top Header (Back button on left + Centered Title & Subtitle)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 8.h),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Left Back Button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        NavigationService.goBack;
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        width: 40.w,
                        height: 40.h,
                        alignment: Alignment.centerLeft,
                        child: SvgPicture.asset(
                          Assets.icons.arrowLeft,
                          width: 22.w,
                          height: 22.h,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Center Title & Subtitle
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 44.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Notifications',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 26.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        // UIHelper.verticalSpace(2.h),
                        Text(
                          'Escalations and platform alerts',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(4.h),

            // 2. Filter Pills Row & "✓ Mark all read" action
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: _buildFilterChip(
                            label: 'All (${viewModel.totalCount})',
                            isSelected:
                                viewModel.selectedFilter ==
                                NotificationFilter.all,
                            onTap: () =>
                                viewModel.setFilter(NotificationFilter.all),
                          ),
                        ),
                        UIHelper.horizontalSpace(6.w),
                        Flexible(
                          child: _buildFilterChip(
                            label: 'Unread (${viewModel.unreadCount})',
                            isSelected:
                                viewModel.selectedFilter ==
                                NotificationFilter.unread,
                            onTap: () =>
                                viewModel.setFilter(NotificationFilter.unread),
                          ),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.horizontalSpace(6.w),

                  // "✓ Mark all read" Button
                  GestureDetector(
                    onTap: () => viewModel.markAllAsRead(),
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.done_all_rounded,
                          size: 14.sp,
                          color: const Color(0xFF00A3FF),
                        ),
                        UIHelper.horizontalSpace(3.w),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Mark all read',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF00A3FF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(6.h),

            // 3. Notification List
            Expanded(
              child: items.isEmpty
                  ? _buildEmptyState(viewModel.selectedFilter)
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 16.h),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => UIHelper.verticalSpace(10.h),
                      itemBuilder: (context, index) {
                        final notification = items[index];
                        return NotificationCard(
                          item: notification,
                          onTap: () {
                            viewModel.toggleReadStatus(notification.id);
                          },
                          onOpenInInbox: () {
                            viewModel.markAsRead(notification.id);
                            // Navigate directly to the Inbox tab (index 2)
                            NavigationService.navigateToWithObject(
                              Routes.navigationScreen,
                              2,
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF10283C)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF007BFF)
                : Colors.white.withValues(alpha: 0.1),
            width: 0.8,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(NotificationFilter filter) {
    final bool isUnreadFilter = filter == NotificationFilter.unread;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56.r,
              height: 56.r,
              decoration: BoxDecoration(
                color: const Color(0xFF0B2135),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF103A5C), width: 1.r),
              ),
              child: Icon(
                isUnreadFilter
                    ? Icons.mark_email_read_rounded
                    : Icons.notifications_off_outlined,
                color: const Color(0xFF00A3FF),
                size: 26.sp,
              ),
            ),
            UIHelper.verticalSpace(14.h),
            Text(
              isUnreadFilter
                  ? 'No unread notifications'
                  : 'No notifications available',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              isUnreadFilter
                  ? 'All notifications have been read.'
                  : 'You have no alerts at this time.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
