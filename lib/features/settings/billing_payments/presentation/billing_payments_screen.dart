import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:setuchat/features/settings/billing_payments/models/pricing_plan_model.dart';
import 'package:setuchat/features/settings/billing_payments/view_models/billing_payments_view_model.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import 'widgets/billing_cycle_toggle.dart';
import 'widgets/current_plan_card.dart';
import 'widgets/payment_history_card.dart';
import 'widgets/pricing_plan_card.dart';
import 'widgets/submit_payment_dialog.dart';

class BillingPaymentsScreen extends StatelessWidget {
  const BillingPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<BillingPaymentsViewModel>(
      create: (_) => locator.isRegistered<BillingPaymentsViewModel>()
          ? locator<BillingPaymentsViewModel>()
          : BillingPaymentsViewModel(),
      child: const _BillingPaymentsContent(),
    );
  }
}

class _BillingPaymentsContent extends StatelessWidget {
  const _BillingPaymentsContent();

  void _openPaymentDialog(
    BuildContext context,
    BillingPaymentsViewModel viewModel, {
    PricingPlanModel? plan,
  }) {
    SubmitPaymentDialog.show(context, viewModel, initialPlan: plan);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<BillingPaymentsViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top Header: Standard Back Button + Left-aligned Title & Subtitle
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 19.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Billing & Payments',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
                        // UIHelper.verticalSpace(2.h),
                        // Text(
                        //   'Subscription, quotas & BDT invoice history',
                        //   style: TextStyle(
                        //     fontFamily: 'Poppins',
                        //     fontSize: 11.5.sp,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.white.withValues(alpha: 0.65),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. Scrollable Content Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 40.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section 1: Current Plan Card & Quotas
                    CurrentPlanCard(
                      viewModel: viewModel,
                      onReactivate: () {
                        if (viewModel.currentPlanStatus == 'TRIAL_EXPIRED') {
                          _openPaymentDialog(
                            context,
                            viewModel,
                            plan: viewModel.availablePlans.firstWhere(
                              (p) => p.title == viewModel.currentPlanName,
                              orElse: () => viewModel.availablePlans.last,
                            ),
                          );
                        } else {
                          viewModel.reactivateWorkspace();
                        }
                      },
                    ),

                    UIHelper.verticalSpace(24.h),

                    // Section 2: Upgrade or Change Package Header
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Upgrade or Change Package',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16.5.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              UIHelper.verticalSpace(3.h),
                              Text(
                                'Select the tier that matches your business scale. All paid plans include BDT pricing and bKash/Nagad support.',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white60,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(12.h),

                    // Billing Cycle Toggle (Monthly vs Yearly)
                    Center(
                      child: BillingCycleToggle(
                        isYearly: viewModel.isYearlyCycle,
                        onToggle: viewModel.toggleBillingCycle,
                      ),
                    ),

                    UIHelper.verticalSpace(20.h),

                    // Vertical Pricing Packages (Business-focused layout)
                    ...viewModel.availablePlans.map((plan) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 18.h),
                        child: PricingPlanCard(
                          plan: plan,
                          isYearly: viewModel.isYearlyCycle,
                          onUpgrade: () => _openPaymentDialog(
                            context,
                            viewModel,
                            plan: plan,
                          ),
                        ),
                      );
                    }),

                    UIHelper.verticalSpace(10.h),

                    // Section 3: Payment Submission History
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Payment Submission History',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              UIHelper.verticalSpace(2.h),
                              Text(
                                'Recent manual bKash & Nagad submissions',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  color: Colors.white54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        // Quick Add TrxID Button
                        InkWell(
                          onTap: () => _openPaymentDialog(context, viewModel),
                          borderRadius: BorderRadius.circular(8.r),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0C243B),
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: const Color(0xFF00C7F2),
                                width: 0.8.r,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.add_rounded,
                                  size: 15.sp,
                                  color: const Color(0xFF00C7F2),
                                ),
                                UIHelper.horizontalSpace(4.w),
                                Text(
                                  'Submit Trx',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF00C7F2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(14.h),

                    // Payment History List
                    if (viewModel.paymentHistory.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24.r),
                        decoration: BoxDecoration(
                          color: const Color(0xFF081422),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFF14273E),
                            width: 0.8.r,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'No payment history records found.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.sp,
                              color: Colors.white38,
                            ),
                          ),
                        ),
                      )
                    else
                      ...viewModel.paymentHistory.map(
                        (payment) => Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: PaymentHistoryCard(payment: payment),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
