import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/chat_view_model.dart';

class ChatInputBar extends StatelessWidget {
  final ChatViewModel viewModel;
  final VoidCallback onOpenCatalog;
  final VoidCallback onOpenFileUpload;

  const ChatInputBar({
    super.key,
    required this.viewModel,
    required this.onOpenCatalog,
    required this.onOpenFileUpload,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF071421),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF0F263C),
            width: 1.r,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. AI Generated Suggestions Chips (Shown when sparkle is active)
          if (viewModel.showAiSuggestions) _buildAiSuggestionsSection(),

          // 2. Quick Replies Autocomplete (Shown when '/' is typed or bookmark tapped)
          if (viewModel.showQuickReplies) _buildQuickRepliesSection(),

          // 3. Smart Toolstrip Row (Quick Replies, AI Suggest, Catalog, File, Polish AI)
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 4.h),
            child: Row(
              children: [
                // Quick Replies Button (Bookmark)
                _buildToolIconButton(
                  icon: Icons.bookmark_border_rounded,
                  tooltip: 'Quick replies',
                  isActive: viewModel.showQuickReplies,
                  onTap: () {
                    viewModel.textController.text = '/';
                    viewModel.textController.selection =
                        const TextSelection.collapsed(offset: 1);
                  },
                ),

                UIHelper.horizontalSpace(8.w),

                // Generate AI Suggestions Button (Sparkle)
                _buildToolIconButton(
                  icon: Icons.auto_awesome_rounded,
                  tooltip: 'Generate AI suggestions',
                  isActive: viewModel.showAiSuggestions,
                  activeColor: const Color(0xFF00E5FF),
                  onTap: viewModel.toggleAiSuggestions,
                ),

                UIHelper.horizontalSpace(8.w),

                // Insert Service from Catalog Button (Bag/Storefront)
                _buildToolIconButton(
                  icon: Icons.storefront_outlined,
                  tooltip: 'Insert service from catalog',
                  onTap: onOpenCatalog,
                ),

                UIHelper.horizontalSpace(8.w),

                // File/Image Upload Button (Attachment)
                _buildToolIconButton(
                  icon: Icons.image_outlined,
                  tooltip: 'Attach file or image',
                  onTap: onOpenFileUpload,
                ),

                const Spacer(),

                // Polish with AI Button
                GestureDetector(
                  onTap: viewModel.polishMessageWithAi,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0C2B42),
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: const Color(0xFF145484),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_fix_high_rounded,
                          color: const Color(0xFF00E5FF),
                          size: 13.sp,
                        ),
                        UIHelper.horizontalSpace(4.w),
                        Text(
                          'Polish with AI',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF00E5FF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 4. Input Text Field & Send Button Row
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Text Field
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A1E30),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: const Color(0xFF14385A),
                        width: 1.r,
                      ),
                    ),
                    child: TextField(
                      controller: viewModel.textController,
                      maxLines: 4,
                      minLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Type a message, / for quick replies, or paste an image...',
                        hintStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.c7C90A2,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                      ),
                    ),
                  ),
                ),

                UIHelper.horizontalSpace(8.w),

                // Send Button
                GestureDetector(
                  onTap: () {
                    viewModel.sendMessage();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 40.r,
                    height: 40.r,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0075FF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.send_rounded,
                      color: Colors.white,
                      size: 18.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    bool isActive = false,
    Color? activeColor,
  }) {
    final color = isActive
        ? (activeColor ?? const Color(0xFF0075FF))
        : Colors.white.withValues(alpha: 0.7);

    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 32.r,
          height: 32.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF0F2C46)
                : Colors.white.withValues(alpha: 0.05),
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive
                  ? const Color(0xFF1B5384)
                  : Colors.white.withValues(alpha: 0.1),
              width: 0.8,
            ),
          ),
          child: Icon(icon, size: 16.sp, color: color),
        ),
      ),
    );
  }

  Widget _buildAiSuggestionsSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: const BoxDecoration(
        color: Color(0xFF081C2C),
        border: Border(
          bottom: BorderSide(color: Color(0xFF0E3250), width: 0.8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: const Color(0xFF00E5FF),
                size: 13.sp,
              ),
              UIHelper.horizontalSpace(5.w),
              Text(
                'AI Suggestions (Tap to send):',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF00E5FF),
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(6.h),
          SizedBox(
            height: 34.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: viewModel.aiSuggestions.length,
              separatorBuilder: (_, index) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final suggestion = viewModel.aiSuggestions[index];
                return GestureDetector(
                  onTap: () {
                    viewModel.sendAiSuggestion(suggestion);
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D2C44),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: const Color(0xFF1E5582),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      suggestion,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickRepliesSection() {
    return Container(
      constraints: BoxConstraints(maxHeight: 160.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: const BoxDecoration(
        color: Color(0xFF081C2C),
        border: Border(
          bottom: BorderSide(color: Color(0xFF0E3250), width: 0.8),
        ),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: viewModel.quickReplies.length,
        itemBuilder: (context, index) {
          final reply = viewModel.quickReplies[index];
          return GestureDetector(
            onTap: () {
              viewModel.selectQuickReply(reply);
            },
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.white.withValues(alpha: 0.06),
                    width: 0.6,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.bolt_rounded,
                    color: const Color(0xFF0075FF),
                    size: 15.sp,
                  ),
                  UIHelper.horizontalSpace(8.w),
                  Expanded(
                    child: Text(
                      reply,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
