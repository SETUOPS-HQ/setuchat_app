import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';

class AiEscalationTakeoverBar extends StatelessWidget {
  final VoidCallback onAcceptChat;

  const AiEscalationTakeoverBar({
    super.key,
    required this.onAcceptChat,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 520;

        return Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 8.h),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFF160E04),
            gradient: const LinearGradient(
              colors: [Color(0xFF1B1104), Color(0xFF130C02)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color(0xFFD97706).withValues(alpha: 0.7),
              width: 1.2.r,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD97706).withValues(alpha: 0.12),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: isWide ? _buildWideLayout() : _buildMobileLayout(),
        );
      },
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Top row: Icon + Title & Tag
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWarningIcon(),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          'Escalated to Support — AI Answering Queries',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(6.w),
                      _buildNeedsHumanTag(),
                    ],
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    'A human agent was requested. AI continues actively answering questions in context until you accept this chat.',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFFD4A373),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        UIHelper.verticalSpace(10.h),

        // 2. Action Button: Accept Chat & Take Over
        _buildAcceptButton(isFullWidth: true),
      ],
    );
  }

  Widget _buildWideLayout() {
    return Row(
      children: [
        _buildWarningIcon(),
        UIHelper.horizontalSpace(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Escalated to Support — AI Answering Queries',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  UIHelper.horizontalSpace(8.w),
                  _buildNeedsHumanTag(),
                ],
              ),
              UIHelper.verticalSpace(2.h),
              Text(
                'A human agent was requested. AI continues actively answering questions in context until you accept this chat.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFFD4A373),
                ),
              ),
            ],
          ),
        ),
        UIHelper.horizontalSpace(12.w),
        _buildAcceptButton(isFullWidth: false),
      ],
    );
  }

  Widget _buildWarningIcon() {
    return Container(
      width: 36.r,
      height: 36.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF2A1A06),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFFD97706).withValues(alpha: 0.5),
          width: 1.r,
        ),
      ),
      child: Icon(
        Icons.warning_amber_rounded,
        color: const Color(0xFFF59E0B),
        size: 20.sp,
      ),
    );
  }

  Widget _buildNeedsHumanTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: const Color(0xFF2E1703),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFFB45309).withValues(alpha: 0.8),
          width: 0.8.r,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5.r,
            height: 5.r,
            decoration: const BoxDecoration(
              color: Color(0xFFF59E0B),
              shape: BoxShape.circle,
            ),
          ),
          UIHelper.horizontalSpace(4.w),
          Text(
            'Needs Human Agent',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 8.5.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFFF59E0B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptButton({required bool isFullWidth}) {
    return GestureDetector(
      onTap: onAcceptChat,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 10.h,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFFA000),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFA000), Color(0xFFFF8F00)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(22.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFA000).withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_add_alt_1_rounded,
              color: const Color(0xFF1B0F00),
              size: 16.sp,
            ),
            UIHelper.horizontalSpace(6.w),
            Text(
              'Accept Chat & Take Over',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1B0F00),
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
