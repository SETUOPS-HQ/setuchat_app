import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/saved_reply_model.dart';
import '../../view_models/saved_replies_view_model.dart';

class SavedReplyDialog extends StatefulWidget {
  final SavedRepliesViewModel viewModel;
  final SavedReplyModel? existingReply;

  const SavedReplyDialog({
    super.key,
    required this.viewModel,
    this.existingReply,
  });

  static Future<void> show(
    BuildContext context,
    SavedRepliesViewModel viewModel, {
    SavedReplyModel? existingReply,
  }) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.70),
      builder: (ctx) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: SavedReplyDialog(
            viewModel: viewModel,
            existingReply: existingReply,
          ),
        );
      },
    );
  }

  @override
  State<SavedReplyDialog> createState() => _SavedReplyDialogState();
}

class _SavedReplyDialogState extends State<SavedReplyDialog> {
  late TextEditingController _titleController;
  late TextEditingController _shortcutController;
  late TextEditingController _contentController;
  SavedReplyVisibility _selectedVisibility = SavedReplyVisibility.teamShared;

  final List<String> _availableVariables = const [
    '{customer_name}',
    '{order_id}',
    '{company_name}',
  ];

  @override
  void initState() {
    super.initState();
    final r = widget.existingReply;
    _titleController = TextEditingController(text: r?.title ?? '');

    String initialShortcut = '';
    if (r != null) {
      initialShortcut = r.shortcut.startsWith('/')
          ? r.shortcut.substring(1)
          : r.shortcut;
    }
    _shortcutController = TextEditingController(text: initialShortcut);
    _contentController = TextEditingController(text: r?.content ?? '');

    if (r != null) {
      _selectedVisibility = r.visibility;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _shortcutController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _insertVariable(String variable) {
    final text = _contentController.text;
    final selection = _contentController.selection;

    if (selection.isValid && selection.start >= 0 && selection.end >= 0) {
      final newText = text.replaceRange(selection.start, selection.end, variable);
      final newCursorPosition = selection.start + variable.length;
      _contentController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newCursorPosition),
      );
    } else {
      // If no active selection, append to the end
      final newText = text.isEmpty
          ? variable
          : (text.endsWith(' ') ? '$text$variable' : '$text $variable');
      _contentController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }

  void _onSave() {
    final title = _titleController.text.trim();
    var shortcutText = _shortcutController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty) {
      _showWarningSnackBar('Please enter a title for the saved reply.');
      return;
    }

    if (shortcutText.isEmpty) {
      _showWarningSnackBar('Please enter a shortcut (e.g. delivery).');
      return;
    }

    if (content.isEmpty) {
      _showWarningSnackBar('Please enter the message content.');
      return;
    }

    final formattedShortcut =
        shortcutText.startsWith('/') ? shortcutText : '/$shortcutText';

    final isEditing = widget.existingReply != null;
    if (isEditing) {
      final updated = widget.existingReply!.copyWith(
        title: title,
        shortcut: formattedShortcut,
        content: content,
        visibility: _selectedVisibility,
      );
      widget.viewModel.updateReply(updated);
    } else {
      final newReply = SavedReplyModel(
        id: 'sr_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        shortcut: formattedShortcut,
        content: content,
        visibility: _selectedVisibility,
        createdAt: DateTime.now(),
      );
      widget.viewModel.addReply(newReply);
    }

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0A2E22),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFF00E5A3).withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: const Color(0xFF00E5A3),
              size: 18.sp,
            ),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                isEditing
                    ? 'Saved reply "$title" updated successfully.'
                    : 'Saved reply "$title" created successfully.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showWarningSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF381216),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Color(0xFFFF5252), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Text(
          message,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingReply != null;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.82.sh,
          maxWidth: 400.w,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0C141F),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: const Color(0xFF1B2D42),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.7),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Header
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 12.w, 12.h),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(7.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0091FF).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(
                      Icons.bookmark_rounded,
                      color: const Color(0xFF00C7F2),
                      size: 18.sp,
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: Text(
                      isEditing ? 'Edit Saved Reply' : 'New Saved Reply',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white54,
                      size: 20.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    splashRadius: 18.r,
                  ),
                ],
              ),
            ),

            const Divider(
              color: Color(0xFF172535),
              height: 1,
              thickness: 1,
            ),

            // 2. Scrollable Form Content
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title *
                    _buildLabelWithAsterisk('Title'),
                    UIHelper.verticalSpace(6.h),
                    _buildTextField(
                      controller: _titleController,
                      hint: 'e.g. Delivery Information',
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Shortcut *
                    _buildLabelWithAsterisk('Shortcut'),
                    UIHelper.verticalSpace(6.h),
                    _buildShortcutField(),

                    UIHelper.verticalSpace(14.h),

                    // Message Content *
                    _buildLabelWithAsterisk('Message Content'),
                    UIHelper.verticalSpace(6.h),
                    _buildContentField(),

                    UIHelper.verticalSpace(10.h),

                    // Variable tags row (Insert: {customer_name} {order_id} {company_name})
                    _buildVariableInsertRow(),

                    UIHelper.verticalSpace(16.h),

                    // Visibility selection
                    Text(
                      'Visibility',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    _buildVisibilitySelector(),
                  ],
                ),
              ),
            ),

            const Divider(
              color: Color(0xFF172535),
              height: 1,
              thickness: 1,
            ),

            // 3. Footer Actions (Cancel, Save Reply)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 14.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: const Color(0xFF22364D),
                        width: 1.r,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 10.h,
                      ),
                      backgroundColor: const Color(0xFF0F1A26),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  ElevatedButton(
                    onPressed: _onSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0C8DF8),
                      elevation: 2,
                      shadowColor: const Color(0xFF0C8DF8).withValues(alpha: 0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22.w,
                        vertical: 10.h,
                      ),
                    ),
                    child: Text(
                      'Save Reply',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelWithAsterisk(String label) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.5.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white.withValues(alpha: 0.9),
        ),
        children: [
          TextSpan(text: label),
          TextSpan(
            text: ' *',
            style: TextStyle(
              color: const Color(0xFFFF5252),
              fontSize: 13.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF08121D),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF1B2E44),
          width: 1.r,
        ),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13.sp,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white30,
          ),
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 12.h,
          ),
        ),
      ),
    );
  }

  Widget _buildShortcutField() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF08121D),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF1B2E44),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 14.w, right: 4.w),
            child: Text(
              '/',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF00C7F2),
              ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: _shortcutController,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: 'delivery',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  color: Colors.white30,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 6.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentField() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF08121D),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF1B2E44),
          width: 1.r,
        ),
      ),
      child: TextField(
        controller: _contentController,
        minLines: 3,
        maxLines: 5,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13.sp,
          color: Colors.white,
          height: 1.45,
        ),
        decoration: InputDecoration(
          hintText: 'Type the message here...',
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white30,
          ),
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 12.h,
          ),
        ),
      ),
    );
  }

  Widget _buildVariableInsertRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Insert:',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white54,
              ),
            ),
            UIHelper.horizontalSpace(6.w),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: _availableVariables.map((variable) {
                    return Padding(
                      padding: EdgeInsets.only(right: 6.w),
                      child: InkWell(
                        onTap: () => _insertVariable(variable),
                        borderRadius: BorderRadius.circular(6.r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0E2235),
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(
                              color: const Color(0xFF1D4569),
                              width: 0.8.r,
                            ),
                          ),
                          child: Text(
                            variable,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF00C7F2),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisibilitySelector() {
    return Row(
      children: [
        // Team Shared Card
        Expanded(
          child: _buildVisibilityCard(
            visibility: SavedReplyVisibility.teamShared,
            title: 'Team Shared',
            subtitle: 'Available to all staff',
          ),
        ),
        UIHelper.horizontalSpace(10.w),
        // Only Me Card
        Expanded(
          child: _buildVisibilityCard(
            visibility: SavedReplyVisibility.onlyMe,
            title: 'Only Me',
            subtitle: 'Private response',
          ),
        ),
      ],
    );
  }

  Widget _buildVisibilityCard({
    required SavedReplyVisibility visibility,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedVisibility == visibility;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedVisibility = visibility;
        });
      },
      borderRadius: BorderRadius.circular(10.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0D253E) : const Color(0xFF09131F),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0C8DF8)
                : const Color(0xFF1A2D42),
            width: isSelected ? 1.4.r : 1.r,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF0C8DF8).withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5.sp,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.white70,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle_rounded,
                    color: const Color(0xFF00C7F2),
                    size: 14.sp,
                  ),
              ],
            ),
            UIHelper.verticalSpace(3.h),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10.sp,
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.65)
                    : Colors.white38,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
