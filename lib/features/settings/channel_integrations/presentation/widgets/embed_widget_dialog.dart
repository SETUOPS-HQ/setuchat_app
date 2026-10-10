import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class EmbedWidgetDialog extends StatelessWidget {
  const EmbedWidgetDialog({super.key});

  static const String snippet =
      '<script src="https://cdn.setuchat.com/widget.js" data-account="1303081059547497" async></script>';

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const EmbedWidgetDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
      decoration: BoxDecoration(
        color: const Color(0xFF07121F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(color: const Color(0xFF14273E), width: 0.8),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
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

          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C7F2).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: SvgPicture.asset(
                  Assets.icons.website,
                  width: 20.r,
                  height: 20.r,
                ),
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Text(
                  'WebChat Widget Snippet',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Text(
            'Paste this lightweight snippet (< 3.1 KB) right before the closing </body> tag on your Shopify, WordPress, or custom site.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.45,
            ),
          ),

          UIHelper.verticalSpace(14.h),

          // Code Container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: const Color(0xFF03070D),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: const Color(0xFF18324E),
                width: 0.8,
              ),
            ),
            child: Text(
              snippet,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11.5.sp,
                color: const Color(0xFF00E5A3),
                height: 1.4,
              ),
            ),
          ),

          UIHelper.verticalSpace(18.h),

          // Copy Code Button
          AccountGradientButton(
            text: 'Copy Widget Snippet',
            icon: Icons.copy_rounded,
            onTap: () {
              Clipboard.setData(const ClipboardData(text: snippet));
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF0C243B),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    side: const BorderSide(color: Color(0xFF00E5A3), width: 0.8),
                  ),
                  duration: const Duration(seconds: 2),
                  content: Text(
                    'Widget snippet copied to clipboard!',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
  }
}
