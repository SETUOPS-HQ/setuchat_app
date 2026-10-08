import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/saved_reply_model.dart';

class SavedReplyCard extends StatelessWidget {
  final SavedReplyModel reply;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const SavedReplyCard({
    super.key,
    required this.reply,
    required this.onEdit,
    required this.onDelete,
  });

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0B243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: const Color(0xFF00C7F2),
              size: 16.sp,
            ),
            UIHelper.horizontalSpace(8.w),
            Expanded(
              child: Text(
                '$label copied to clipboard',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TextSpan> _buildContentSpans(String content) {
    final List<TextSpan> spans = [];
    final regex = RegExp(r'\{[a-zA-Z0-9_]+\}');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(content)) {
      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(
            text: content.substring(lastMatchEnd, match.start),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              height: 1.45,
            ),
          ),
        );
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: TextStyle(
            color: const Color(0xFF00C7F2),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            height: 1.45,
          ),
        ),
      );
      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < content.length) {
      spans.add(
        TextSpan(
          text: content.substring(lastMatchEnd),
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            height: 1.45,
          ),
        ),
      );
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final isTeamShared = reply.visibility == SavedReplyVisibility.teamShared;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1522),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF162A40),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Card Top Bar: Shortcut Badge + Visibility Badge
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Shortcut badge with copy button
                InkWell(
                  onTap: () => _copyToClipboard(
                    context,
                    reply.formattedShortcut,
                    'Shortcut ${reply.formattedShortcut}',
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A2238),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFF13476E),
                        width: 0.8.r,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          reply.formattedShortcut,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF00C7F2),
                            letterSpacing: -0.2,
                          ),
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Icon(
                          Icons.copy_rounded,
                          size: 13.sp,
                          color: const Color(0xFF00C7F2).withValues(alpha: 0.8),
                        ),
                      ],
                    ),
                  ),
                ),

                // Visibility pill badge
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: isTeamShared
                        ? const Color(0xFF0A2E22)
                        : const Color(0xFF2C2210),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: isTeamShared
                          ? const Color(0xFF14533C)
                          : const Color(0xFF4A3816),
                      width: 0.8.r,
                    ),
                  ),
                  child: Text(
                    reply.visibility.badgeText,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w600,
                      color: isTeamShared
                          ? const Color(0xFF00E5A3)
                          : const Color(0xFFFFB300),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. Middle Body: Title and Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reply.title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
                UIHelper.verticalSpace(4.h),
                RichText(
                  text: TextSpan(
                    children: _buildContentSpans(reply.content),
                  ),
                ),
              ],
            ),
          ),

          UIHelper.verticalSpace(10.h),

          // 3. Bottom Action Row: Divider + Date & Actions
          const Divider(
            color: Color(0xFF142435),
            height: 1,
            thickness: 1,
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Date with calendar icon
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 11.sp,
                      color: Colors.white38,
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      reply.displayDate,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Quick Copy message button
                    IconButton(
                      onPressed: () => _copyToClipboard(
                        context,
                        reply.content,
                        'Message content',
                      ),
                      icon: Icon(
                        Icons.content_copy_rounded,
                        size: 16.sp,
                        color: Colors.white54,
                      ),
                      tooltip: 'Copy message',
                      splashRadius: 18.r,
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(7.r),
                    ),
                    UIHelper.horizontalSpace(6.w),
                    // Edit button
                    IconButton(
                      onPressed: onEdit,
                      icon: Icon(
                        Icons.edit_outlined,
                        size: 17.sp,
                        color: const Color(0xFF0C8DF8),
                      ),
                      tooltip: 'Edit',
                      splashRadius: 18.r,
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(7.r),
                    ),
                    UIHelper.horizontalSpace(6.w),
                    // Delete button
                    IconButton(
                      onPressed: onDelete,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 17.sp,
                        color: const Color(0xFFFF5252),
                      ),
                      tooltip: 'Delete',
                      splashRadius: 18.r,
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(7.r),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
