import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

/// Data model representing a Terms & Conditions section.
/// Structured so that API responses can seamlessly populate it.
class TermsSectionItem {
  final String number;
  final String title;
  final String description;
  final List<String> bulletPoints;

  const TermsSectionItem({
    required this.number,
    required this.title,
    required this.description,
    this.bulletPoints = const [],
  });
}

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  // Placeholder content structured for future dynamic API consumption
  static const List<TermsSectionItem> _termsSections = [
    PolicySectionItemWrapper(
      number: '01',
      title: 'Acceptance of Terms',
      description:
          'By accessing, registering with, or utilizing SetuChat ("the Platform"), you confirm that you have read, understood, and agreed to be legally bound by these Terms & Conditions and our Privacy Policy. If you do not accept these terms, you must not access or use the service.',
    ),
    PolicySectionItemWrapper(
      number: '02',
      title: 'Account Registration & Security',
      description:
          'When creating an account, you agree to provide authentic and accurate business information. You are solely responsible for:',
      bulletPoints: [
        'Safeguarding login credentials and API keys allocated to your workspace.',
        'All communications, automated replies, and actions dispatched under your account.',
        'Ensuring teammates invited to your workspace adhere to these terms and acceptable security practices.',
      ],
    ),
    PolicySectionItemWrapper(
      number: '03',
      title: 'Permitted Use & AI Messaging Conduct',
      description:
          'SetuChat provides AI-assisted omnichannel routing. Users agree NOT to:',
      bulletPoints: [
        'Send unsolicited mass commercial broadcasts (spam) violating Meta WhatsApp Business Policies.',
        'Disseminate fraudulent, harassing, defamatory, or unlawful promotional material.',
        'Reverse-engineer, decompile, or attempt to compromise Platform infrastructure and connected API gateways.',
        'Use the AI training features to ingest proprietary information without requisite legal authority.',
      ],
    ),
    PolicySectionItemWrapper(
      number: '04',
      title: 'Third-Party Integrations & Carrier Gateway',
      description:
          'SetuChat connects with external providers (Meta, Shopify, WooCommerce, Pathao, Steadfast, RedX):',
      bulletPoints: [
        'You acknowledge that external platform availability, downtime, or policy changes by Meta or couriers are beyond our direct control.',
        'Courier shipping fees, delivery fulfillment accuracy, and parcel loss claims remain strictly between the merchant and the respective courier provider.',
      ],
    ),
    PolicySectionItemWrapper(
      number: '05',
      title: 'Subscription Fees, Renewals & Cancellation',
      description:
          'Access to premium tiers (Pro, Enterprise) is billed on recurring monthly or annual schedules:',
      bulletPoints: [
        'Fees are processed via supported payment methods (bKash, credit/debit cards).',
        'You may cancel subscriptions at any time via Settings > Billing & Payments. Cancellation takes effect at the close of the current billing cycle.',
        'Payments are non-refundable except where mandated by applicable consumer protection regulations.',
      ],
    ),
    PolicySectionItemWrapper(
      number: '06',
      title: 'Intellectual Property & Merchant Ownership',
      description:
          'You retain full intellectual property ownership of your store products, customer lists, and chat transcripts. SetuChat retains exclusive rights to the Platform architecture, brand assets, proprietary software, and custom AI routing algorithms.',
    ),
    PolicySectionItemWrapper(
      number: '07',
      title: 'Limitation of Liability & Warranty Disclaimer',
      description:
          'The Platform is provided on an "as-is" and "as-available" basis without warranties of any kind. SetuChat shall not be liable for indirect, incidental, or consequential damages resulting from channel outages, API throttling, or lost profits.',
    ),
    PolicySectionItemWrapper(
      number: '08',
      title: 'Termination & Legal Inquiries',
      description:
          'SetuChat reserves the right to suspend or terminate accounts that breach these terms. For inquiries regarding enterprise contracts or service level agreements, contact legal@setuops.com.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top Header: Standard Back Button + Left-aligned Title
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
                          'Terms & Conditions',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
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
                    // Version & Effective Date Badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF081422),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: const Color(0xFF14273E),
                          width: 0.9.r,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.description_outlined,
                            color: const Color(0xFF7C90A2),
                            size: 18.sp,
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Expanded(
                            child: Text(
                              'Effective: October 2026 • Platform Terms Version 1.2',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF7C90A2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),

                    // Intro Summary
                    Text(
                      'Please read these terms carefully before utilizing SetuChat services. They govern your access to our omnichannel inbox, AI automation, and fulfillment integrations.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.72),
                        height: 1.5,
                      ),
                    ),
                    UIHelper.verticalSpace(20.h),

                    // Terms Sections (Ready for API array mapping)
                    ...List.generate(
                      _termsSections.length,
                      (index) => _buildSectionCard(_termsSections[index]),
                    ),

                    UIHelper.verticalSpace(12.h),

                    // Legal Help Banner
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(14.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFF081422),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: const Color(0xFF14273E),
                          width: 0.9.r,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Need custom enterprise terms or SLA?',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            'For customized enterprise service agreements or legal inquiries, reach out to legal@setuops.com.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              color: Colors.white.withValues(alpha: 0.6),
                              height: 1.4,
                            ),
                          ),
                        ],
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

  Widget _buildSectionCard(TermsSectionItem item) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.9.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF7C90A2).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  item.number,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF7C90A2),
                  ),
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: Text(
                  item.title,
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
          UIHelper.verticalSpace(10.h),
          Text(
            item.description,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.75),
              height: 1.45,
            ),
          ),
          if (item.bulletPoints.isNotEmpty) ...[
            UIHelper.verticalSpace(10.h),
            ...item.bulletPoints.map((point) {
              return Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 5.h),
                      child: Container(
                        width: 5.r,
                        height: 5.r,
                        decoration: const BoxDecoration(
                          color: Color(0xFF7C90A2),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Expanded(
                      child: Text(
                        point,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          color: Colors.white.withValues(alpha: 0.65),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}

/// Helper typedef wrapper to match constructor cleanly
typedef PolicySectionItemWrapper = TermsSectionItem;
