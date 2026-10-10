import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class WebhookEndpointCard extends StatelessWidget {
  final String callbackUrl;
  final String verifyToken;
  final bool isPinging;
  final String? pingResult;
  final VoidCallback onPing;

  const WebhookEndpointCard({
    super.key,
    required this.callbackUrl,
    required this.verifyToken,
    required this.isPinging,
    this.pingResult,
    required this.onPing,
  });

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Color(0xFF00C7F2), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: const Color(0xFF00C7F2), size: 18.sp),
            UIHelper.horizontalSpace(8.w),
            Expanded(
              child: Text(
                '$label copied to clipboard!',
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Callback URL Item
          _buildCopyItem(
            context: context,
            title: 'Callback URL',
            subtitle:
                'Point your Facebook App Webhooks callback to this public production endpoint.',
            value: callbackUrl,
            displayValue: callbackUrl,
          ),

          UIHelper.verticalSpace(14.h),
          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.7),
            height: 1,
            thickness: 0.8,
          ),
          UIHelper.verticalSpace(14.h),

          // 2. Verify Token Item
          _buildCopyItem(
            context: context,
            title: 'Verify Token',
            subtitle:
                'Required challenge verification token for Meta webhook subscription.',
            value: verifyToken,
            displayValue: verifyToken,
          ),

          UIHelper.verticalSpace(14.h),
          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.7),
            height: 1,
            thickness: 0.8,
          ),
          UIHelper.verticalSpace(14.h),

          // 3. Live Endpoint Diagnostic Item
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Live Endpoint Diagnostic',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Text(
                'Send an automated test challenge ping to verify that your webhook listener is active.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.6),
                  height: 1.4,
                ),
              ),
              UIHelper.verticalSpace(12.h),

              // Ping Button & Result
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: isPinging ? null : onPing,
                    icon: isPinging
                        ? SizedBox(
                            width: 14.r,
                            height: 14.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFFFFB300),
                              ),
                            ),
                          )
                        : Icon(
                            Icons.bolt_rounded,
                            size: 16.sp,
                            color: const Color(0xFFFFB300),
                          ),
                    label: Text(
                      isPinging ? 'Pinging...' : 'Ping Webhook',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFFFB300),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFFFFB300).withValues(alpha: 0.08),
                      side: BorderSide(
                        color: const Color(0xFFFFB300).withValues(alpha: 0.4),
                        width: 0.8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 9.h,
                      ),
                    ),
                  ),
                ],
              ),

              if (pingResult != null) ...[
                UIHelper.verticalSpace(10.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E5A3).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: const Color(0xFF00E5A3).withValues(alpha: 0.3),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: const Color(0xFF00E5A3),
                        size: 15.sp,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Flexible(
                        child: Text(
                          pingResult!,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF00E5A3),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCopyItem({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String value,
    required String displayValue,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13.5.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        UIHelper.verticalSpace(4.h),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.6),
            height: 1.4,
          ),
        ),
        UIHelper.verticalSpace(10.h),
        // Code box with copy button
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: const Color(0xFF03080E),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: const Color(0xFF162D46),
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  displayValue,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12.sp,
                    color: const Color(0xFF00C7F2),
                    letterSpacing: -0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              InkWell(
                onTap: () => _copyToClipboard(context, value, title),
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: Icon(
                    Icons.copy_rounded,
                    color: Colors.white70,
                    size: 16.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
