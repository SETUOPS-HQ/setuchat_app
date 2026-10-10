import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/billing_payments/models/payment_submission_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class PaymentHistoryCard extends StatelessWidget {
  final PaymentSubmissionModel payment;

  const PaymentHistoryCard({
    super.key,
    required this.payment,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(payment.status);
    final statusBg = _getStatusBg(payment.status);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.8.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Plan title & Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  payment.planAndCycle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.5.h),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.6),
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  payment.status.label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 2: Method chip, Date & Amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.5.h),
                      decoration: BoxDecoration(
                        color: payment.method.toUpperCase() == 'BKASH'
                            ? const Color(0xFFE2136E).withValues(alpha: 0.18)
                            : const Color(0xFFF7941D).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: payment.method.toUpperCase() == 'BKASH'
                              ? const Color(0xFFE2136E)
                              : const Color(0xFFF7941D),
                          width: 0.7.r,
                        ),
                      ),
                      child: Text(
                        payment.method,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: payment.method.toUpperCase() == 'BKASH'
                              ? const Color(0xFFFF5494)
                              : const Color(0xFFFFA726),
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Flexible(
                      child: Text(
                        payment.date,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Text(
                '৳${_formatPrice(payment.amount)} ${payment.currency}',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.5.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Row 3: Transaction ID with copy button
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1B2C),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'TrxID: ',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white38,
                      ),
                    ),
                    Text(
                      payment.transactionId,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00C7F2),
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: payment.transactionId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: const Color(0xFF0C243B),
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 1),
                        content: Text(
                          'TrxID copied: ${payment.transactionId}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(4.r),
                  child: Row(
                    children: [
                      Icon(
                        Icons.copy_rounded,
                        size: 13.sp,
                        color: Colors.white54,
                      ),
                      UIHelper.horizontalSpace(4.w),
                      Text(
                        'Copy',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pendingVerification:
        return const Color(0xFFFFB300);
      case PaymentStatus.verified:
        return const Color(0xFF00E5A3);
      case PaymentStatus.failed:
        return const Color(0xFFFF5252);
    }
  }

  Color _getStatusBg(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pendingVerification:
        return const Color(0xFF2E2405);
      case PaymentStatus.verified:
        return const Color(0xFF052B1E);
      case PaymentStatus.failed:
        return const Color(0xFF330F14);
    }
  }

  String _formatPrice(int price) {
    if (price >= 1000) {
      final s = price.toString();
      final thousands = s.substring(0, s.length - 3);
      final lastThree = s.substring(s.length - 3);
      return '$thousands,$lastThree';
    }
    return price.toString();
  }
}
