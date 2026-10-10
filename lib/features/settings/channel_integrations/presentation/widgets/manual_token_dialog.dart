import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/channel_models.dart';

class ManualTokenDialog extends StatefulWidget {
  final ChannelType type;
  final Function(String name, String token) onSave;

  const ManualTokenDialog({
    super.key,
    required this.type,
    required this.onSave,
  });

  static Future<void> show(
    BuildContext context, {
    required ChannelType type,
    required Function(String name, String token) onSave,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ManualTokenDialog(type: type, onSave: onSave),
    );
  }

  @override
  State<ManualTokenDialog> createState() => _ManualTokenDialogState();
}

class _ManualTokenDialogState extends State<ManualTokenDialog> {
  final _nameController = TextEditingController();
  final _tokenController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  String _getTitle() {
    switch (widget.type) {
      case ChannelType.messenger:
        return 'Facebook Manual Token';
      case ChannelType.instagram:
        return 'Instagram Graph API Token';
      case ChannelType.whatsapp:
        return 'WhatsApp Cloud API Setup';
      case ChannelType.webchat:
        return 'WebChat Configuration';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20.w,
        14.h,
        20.w,
        MediaQuery.of(context).viewInsets.bottom + 28.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF07121F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(color: const Color(0xFF14273E), width: 0.8),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              _getTitle(),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              'Enter your custom API credentials or page permanent token to connect.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
            UIHelper.verticalSpace(16.h),

            // Name field
            Text(
              'Display / Page Name',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            TextField(
              controller: _nameController,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: 'e.g. My Business Page',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  color: Colors.white30,
                ),
                filled: true,
                fillColor: const Color(0xFF03070E),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 11.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF162D46)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF162D46)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF00C7F2)),
                ),
              ),
            ),

            UIHelper.verticalSpace(14.h),

            // Token field
            Text(
              'Permanent Access Token',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            TextField(
              controller: _tokenController,
              maxLines: 2,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: 'EAAB... (Paste token here)',
                hintStyle: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12.sp,
                  color: Colors.white30,
                ),
                filled: true,
                fillColor: const Color(0xFF03070E),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 11.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF162D46)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF162D46)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Color(0xFF00C7F2)),
                ),
              ),
            ),

            UIHelper.verticalSpace(20.h),

            AccountGradientButton(
              text: 'Save & Authenticate',
              icon: Icons.check_circle_outline_rounded,
              onTap: () {
                final name = _nameController.text.trim().isEmpty
                    ? 'Connected Channel'
                    : _nameController.text.trim();
                final token = _tokenController.text.trim();
                if (token.isNotEmpty) {
                  widget.onSave(name, token);
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a valid token.'),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
