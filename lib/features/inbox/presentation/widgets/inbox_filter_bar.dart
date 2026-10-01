import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/inbox_conversation_model.dart';
import '../../view_models/inbox_view_model.dart';

class InboxFilterBar extends StatelessWidget {
  final InboxViewModel viewModel;

  const InboxFilterBar({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 1. All Contacts Dropdown Button (Image 1 & Image 2)
        Expanded(
          flex: 12,
          child: _buildContactsDropdown(context),
        ),

        UIHelper.horizontalSpace(8.w),

        // 2. All Channels Dropdown Button (Image 1 & Image 3)
        Expanded(
          flex: 11,
          child: _buildChannelsDropdown(context),
        ),

        UIHelper.horizontalSpace(8.w),

        // 3. Refresh Action Button
        GestureDetector(
          onTap: () {
            viewModel.refresh();
          },
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 38.r,
            height: 38.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF081827),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF13324C),
                width: 1.r,
              ),
            ),
            child: Icon(
              Icons.refresh_rounded,
              color: Colors.white.withValues(alpha: 0.85),
              size: 20.sp,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactsDropdown(BuildContext context) {
    return PopupMenuButton<ContactFilterType>(
      initialValue: viewModel.selectedContactFilter,
      onSelected: (ContactFilterType value) {
        viewModel.setContactFilter(value);
      },
      offset: Offset(0, 44.h),
      color: const Color(0xFF081827),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(
          color: Color(0xFF1B3B5C),
          width: 1.0,
        ),
      ),
      itemBuilder: (BuildContext context) {
        // Items from Image 2
        return [
          ContactFilterType.allContacts,
          ContactFilterType.assignedToMe,
          ContactFilterType.orderRequest,
          ContactFilterType.unreplied,
          ContactFilterType.needHuman,
          ContactFilterType.resolved,
        ].map((ContactFilterType item) {
          final isSelected = viewModel.selectedContactFilter == item;
          final isNeedHuman = item == ContactFilterType.needHuman;

          return PopupMenuItem<ContactFilterType>(
            value: item,
            height: 44.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0F263C)
                    : const Color(0xFF061422),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF0075FF)
                      : const Color(0xFF10283F),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: isNeedHuman
                          ? const Color(0xFFFF2D55)
                          : const Color(0xFF0E2A47),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      '${item.count}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        height: 38.h,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0075FF),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                viewModel.selectedContactFilter.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            UIHelper.horizontalSpace(5.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
              decoration: BoxDecoration(
                color: const Color(0xFF062B54),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                '${viewModel.selectedContactFilter.count}',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            UIHelper.horizontalSpace(3.w),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChannelsDropdown(BuildContext context) {
    return PopupMenuButton<ChannelFilterType>(
      initialValue: viewModel.selectedChannel,
      onSelected: (ChannelFilterType value) {
        viewModel.setChannelFilter(value);
      },
      offset: Offset(0, 44.h),
      color: const Color(0xFF081827),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(
          color: Color(0xFF1B3B5C),
          width: 1.0,
        ),
      ),
      itemBuilder: (BuildContext context) {
        // Items from Image 3
        return [
          _buildChannelMenuItem(
            channel: ChannelFilterType.all,
            label: 'All Channels',
            iconPath: null,
          ),
          _buildChannelMenuItem(
            channel: ChannelFilterType.whatsapp,
            label: 'WhatsApp',
            iconPath: Assets.icons.whatsapp,
          ),
          _buildChannelMenuItem(
            channel: ChannelFilterType.facebook,
            label: 'Facebook',
            iconPath: Assets.icons.messenger,
          ),
          _buildChannelMenuItem(
            channel: ChannelFilterType.instagram,
            label: 'Instagram',
            iconPath: Assets.icons.instagram,
          ),
          _buildChannelMenuItem(
            channel: ChannelFilterType.webchat,
            label: 'Webchat',
            iconPath: Assets.icons.website,
          ),
        ];
      },
      child: Container(
        height: 38.h,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0075FF),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                viewModel.selectedChannel.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            UIHelper.horizontalSpace(3.w),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<ChannelFilterType> _buildChannelMenuItem({
    required ChannelFilterType channel,
    required String label,
    required String? iconPath,
  }) {
    final isSelected = viewModel.selectedChannel == channel;

    return PopupMenuItem<ChannelFilterType>(
      value: channel,
      height: 44.h,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color:
              isSelected ? const Color(0xFF0F263C) : const Color(0xFF061422),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF0075FF) : const Color(0xFF10283F),
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            if (iconPath != null) ...[
              SvgPicture.asset(iconPath, width: 18.r, height: 18.r),
              UIHelper.horizontalSpace(10.w),
            ] else ...[
              Icon(
                Icons.grid_view_rounded,
                size: 16.sp,
                color: const Color(0xFF0075FF),
              ),
              UIHelper.horizontalSpace(10.w),
            ],
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
