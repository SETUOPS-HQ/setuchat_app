import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/features/settings/billing_payments/models/pricing_plan_model.dart';
import 'package:setuchat/features/settings/billing_payments/view_models/billing_payments_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class SubmitPaymentDialog extends StatefulWidget {
  final BillingPaymentsViewModel viewModel;
  final PricingPlanModel? initialPlan;

  const SubmitPaymentDialog({
    super.key,
    required this.viewModel,
    this.initialPlan,
  });

  static Future<void> show(
    BuildContext context,
    BillingPaymentsViewModel viewModel, {
    PricingPlanModel? initialPlan,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => SubmitPaymentDialog(
        viewModel: viewModel,
        initialPlan: initialPlan,
      ),
    );
  }

  @override
  State<SubmitPaymentDialog> createState() => _SubmitPaymentDialogState();
}

class _SubmitPaymentDialogState extends State<SubmitPaymentDialog> {
  late PricingPlanModel _selectedPlan;
  String _selectedMethod = 'BKASH';
  late final TextEditingController _trxController;
  String? _errorText;

  final String _bkashMerchantNumber = '01886-904123';
  final String _nagadMerchantNumber = '01712-885432';

  @override
  void initState() {
    super.initState();
    _selectedPlan = widget.initialPlan ?? widget.viewModel.availablePlans[1];
    _trxController = TextEditingController();
  }

  @override
  void dispose() {
    _trxController.dispose();
    super.dispose();
  }

  String get _currentMerchantNumber =>
      _selectedMethod == 'BKASH' ? _bkashMerchantNumber : _nagadMerchantNumber;

  int get _amountToPay =>
      _selectedPlan.priceForCycle(widget.viewModel.isYearlyCycle);

  void _handleSubmit() {
    final trx = _trxController.text.trim();
    if (trx.isEmpty) {
      setState(() {
        _errorText = 'Please enter your Transaction ID (TrxID)';
      });
      return;
    }

    widget.viewModel.submitPayment(
      planTitle: _selectedPlan.title,
      method: _selectedMethod,
      transactionId: trx,
      amount: _amountToPay,
    );

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: const BorderSide(color: Color(0xFF00E5A3), width: 0.8),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded,
                color: const Color(0xFF00E5A3), size: 20.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Payment submitted for ${_selectedPlan.title}! Verification is in progress.',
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

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Container(
        constraints: BoxConstraints(maxHeight: 0.88.sh),
        padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 18.h),
        decoration: BoxDecoration(
          color: const Color(0xFF081422),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xFF19344F),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(7.r),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00C7F2).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.receipt_long_rounded,
                          color: const Color(0xFF00C7F2),
                          size: 19.sp,
                        ),
                      ),
                      UIHelper.horizontalSpace(10.w),
                      Text(
                        'Submit Payment',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16.5.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded,
                        color: Colors.white54, size: 20.sp),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),

              UIHelper.verticalSpace(14.h),

              // Plan selector chips
              Text(
                'Selected Plan',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              UIHelper.verticalSpace(6.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                children: widget.viewModel.availablePlans.map((plan) {
                  final isSelected = plan.id == _selectedPlan.id;
                  return ChoiceChip(
                    label: Text(plan.title),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedPlan = plan);
                    },
                    labelStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.sp,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? Colors.white : Colors.white60,
                    ),
                    selectedColor: const Color(0xFF133656),
                    backgroundColor: const Color(0xFF0C1D2E),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF00C7F2)
                          : const Color(0xFF19324A),
                      width: 0.8.r,
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  );
                }).toList(),
              ),

              UIHelper.verticalSpace(14.h),

              // Payment Method (bKash / Nagad)
              Text(
                'Payment Method',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              UIHelper.verticalSpace(6.h),
              Row(
                children: [
                  Expanded(
                    child: _buildMethodTile(
                      method: 'BKASH',
                      label: 'bKash Merchant',
                      color: const Color(0xFFE2136E),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: _buildMethodTile(
                      method: 'NAGAD',
                      label: 'Nagad Merchant',
                      color: const Color(0xFFF7941D),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(14.h),

              // Merchant number box with copy
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1B2C),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFF1B3652),
                    width: 0.8.r,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$_selectedMethod Merchant Number:',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white60,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(
                              ClipboardData(text: _currentMerchantNumber),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: const Color(0xFF0C243B),
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 1),
                                content: Text(
                                  'Merchant number copied: $_currentMerchantNumber',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Icon(Icons.copy_rounded,
                                  color: const Color(0xFF00C7F2), size: 13.sp),
                              UIHelper.horizontalSpace(4.w),
                              Text(
                                'Copy',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00C7F2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(4.h),
                    Text(
                      _currentMerchantNumber,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(6.h),
                    Text(
                      'Payable Amount: ৳${_amountToPay.toString()} BDT (${widget.viewModel.isYearlyCycle ? 'Yearly' : 'Monthly'})',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00E5A3),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(14.h),

              // TrxID Input Field
              Text(
                'Transaction ID (TrxID) *',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              UIHelper.verticalSpace(6.h),
              TextField(
                controller: _trxController,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white,
                ),
                onChanged: (_) {
                  if (_errorText != null) setState(() => _errorText = null);
                },
                decoration: InputDecoration(
                  hintText: 'e.g. 9J28DA10K',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white30,
                  ),
                  errorText: _errorText,
                  filled: true,
                  fillColor: const Color(0xFF0A1828),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(
                        color: Color(0xFF19344F), width: 0.8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(
                        color: Color(0xFF19344F), width: 0.8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(
                        color: Color(0xFF00C7F2), width: 1.2),
                  ),
                ),
              ),

              UIHelper.verticalSpace(18.h),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: Color(0xFF203C58), width: 0.8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 11.h),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.5.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: AccountGradientButton(
                      text: 'Submit Verification',
                      onTap: _handleSubmit,
                      height: 42.h,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodTile({
    required String method,
    required String label,
    required Color color,
  }) {
    final isSelected = _selectedMethod == method;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = method),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.15) : const Color(0xFF0B1B2C),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected ? color : const Color(0xFF19334C),
            width: isSelected ? 1.2.r : 0.8.r,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8.r,
              height: 8.r,
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.white30,
                shape: BoxShape.circle,
              ),
            ),
            UIHelper.horizontalSpace(6.w),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.white60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
