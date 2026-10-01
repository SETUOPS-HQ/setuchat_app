import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../inbox/models/inbox_conversation_model.dart';
import '../../view_models/chat_view_model.dart';

class ChatHeader extends StatelessWidget {
  final ChatViewModel viewModel;
  final VoidCallback onOpenQuickActions;

  const ChatHeader({
    super.key,
    required this.viewModel,
    required this.onOpenQuickActions,
  });

  @override
  Widget build(BuildContext context) {
    final profile = viewModel.customerProfile;

    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 6.h, 12.w, 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF071421),
        border: Border(
          bottom: BorderSide(color: const Color(0xFF0F263C), width: 1.r),
        ),
      ),
      child: Row(
        children: [
          // 1. Back button
          GestureDetector(
            onTap: () => NavigationService.goBack,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 26.w,
              height: 36.h,
              alignment: Alignment.centerLeft,
              child: SvgPicture.asset(
                Assets.icons.arrowLeft,
                width: 18.w,
                height: 18.h,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),

          // 2. Avatar with online green indicator
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipOval(
                child: Image.asset(
                  profile.avatarPath,
                  width: 36.r,
                  height: 36.r,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 9.r,
                  height: 9.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E676),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF071421),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.horizontalSpace(8.w),

          // 3. Name, Platform badge, and Subtitle details
          Expanded(
            child: GestureDetector(
              onTap: onOpenQuickActions,
              behavior: HitTestBehavior.opaque,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          profile.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14.5.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(4.w),
                      _buildPlatformBadge(profile.platform),
                    ],
                  ),
                  UIHelper.verticalSpace(2.h),
                  Text(
                    '${profile.location} • ${profile.customerId}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),

          UIHelper.horizontalSpace(5.w),

          // 4. Mode Toggle (Human Mode / AI Mode) with green indicator
          GestureDetector(
            onTap: viewModel.toggleAiMode,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: viewModel.isAiMode
                    ? const Color(0xFF07293E)
                    : const Color(0xFF0B243B),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: viewModel.isAiMode
                      ? const Color(0xFF00A3FF)
                      : const Color(0xFF1E507A),
                  width: 1.r,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 5.5.r,
                    height: 5.5.r,
                    decoration: BoxDecoration(
                      color: viewModel.isAiMode
                          ? const Color(0xFF00E5FF)
                          : const Color(0xFF00E676),
                      shape: BoxShape.circle,
                    ),
                  ),
                  UIHelper.horizontalSpace(3.w),
                  Text(
                    viewModel.isAiMode ? 'AI Mode' : 'Human Mode',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 8.5.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          UIHelper.horizontalSpace(4.w),

          // 5. Close / Closed Button
          GestureDetector(
            onTap: viewModel.toggleCloseConversation,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: viewModel.isClosed
                    ? const Color(0xFF132233)
                    : const Color(0xFF38101A),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: viewModel.isClosed
                      ? const Color(0xFF2E4D6D)
                      : const Color(0xFFFF2D55).withValues(alpha: 0.6),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    viewModel.isClosed
                        ? Icons.check_circle_outline_rounded
                        : Icons.close_rounded,
                    color: viewModel.isClosed
                        ? const Color(0xFF00E676)
                        : const Color(0xFFFF4D6D),
                    size: 11.sp,
                  ),
                  UIHelper.horizontalSpace(2.w),
                  Text(
                    viewModel.isClosed ? 'Closed' : 'Close',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 8.5.sp,
                      fontWeight: FontWeight.w600,
                      color: viewModel.isClosed
                          ? const Color(0xFF00E676)
                          : const Color(0xFFFF4D6D),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlatformBadge(ChannelType platform) {
    Color bg;
    String name;

    switch (platform) {
      case ChannelType.facebook:
        bg = const Color(0xFF1877F2);
        name = 'Facebook';
        break;
      case ChannelType.whatsapp:
        bg = const Color(0xFF25D366);
        name = 'WhatsApp';
        break;
      case ChannelType.instagram:
        bg = const Color(0xFFE4405F);
        name = 'Instagram';
        break;
      case ChannelType.webchat:
        bg = const Color(0xFF0075FF);
        name = 'Webchat';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: bg.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: bg.withValues(alpha: 0.6), width: 0.6),
      ),
      child: Text(
        name,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 8.5.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}
