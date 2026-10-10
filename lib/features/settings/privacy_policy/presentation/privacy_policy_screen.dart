import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

/// Data model representing a Privacy Policy section.
/// Structured so that API responses can seamlessly populate it.
class PolicySectionItem {
  final String number;
  final String title;
  final String description;
  final List<String> bulletPoints;

  const PolicySectionItem({
    required this.number,
    required this.title,
    required this.description,
    this.bulletPoints = const [],
  });
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  // Placeholder content structured for future dynamic API consumption
  static const List<PolicySectionItem> _policySections = [
    PolicySectionItem(
      number: '01',
      title: 'Information We Collect',
      description:
          'SetuChat collects information necessary to provide seamless omnichannel customer support, order processing, and automated messaging capabilities:',
      bulletPoints: [
        'Account & Workspace: Name, email address, organization name, phone number, and authentication credentials.',
        'Connected Channels: Access tokens, webhooks, and public profile IDs from Meta (Messenger, Instagram), WhatsApp Business API, and website chat widgets.',
        'Conversations & Orders: Message text, timestamps, attachments, customer shipping addresses, and synced store orders.',
        'Usage & Diagnostics: Device identifiers, log events, API latency metrics, and performance analytics.',
      ],
    ),
    PolicySectionItem(
      number: '02',
      title: 'How We Use Your Information',
      description:
          'We use the data we collect solely to empower your customer communication and fulfillment workflows:',
      bulletPoints: [
        'Routing incoming customer inquiries across Messenger, WhatsApp, and WebChat to your unified inbox.',
        'Enabling AI bot automated responses, smart tag suggestions, and knowledge retrieval based on your workspace settings.',
        'Triggering 1-click parcel bookings and tracking status sync with partner couriers (Steadfast, Pathao, RedX).',
        'Preventing unauthorized access, fraudulent activities, and platform abuse.',
      ],
    ),
    PolicySectionItem(
      number: '03',
      title: 'Data Security & Storage Standards',
      description:
          'Protecting your merchant and customer data is fundamental to SetuChat. We apply robust enterprise safeguards:',
      bulletPoints: [
        'All data in transit is encrypted using modern TLS 1.3 cryptographic protocols.',
        'Stored databases, media backups, and sensitive channel tokens are encrypted at rest using AES-256 standard.',
        'Strict role-based access control (RBAC) ensures only authorized workspace members can view customer conversations.',
        'We never sell, rent, or monetize your store data or customer contact records with third-party data brokers.',
      ],
    ),
    PolicySectionItem(
      number: '04',
      title: 'Third-Party Channel & API Disclosures',
      description:
          'To bridge multiple platforms, SetuChat interacts with third-party service providers under strict data-protection agreements:',
      bulletPoints: [
        'Meta Platforms (WhatsApp & Messenger APIs): In accordance with Meta Platform Terms and Data Policies.',
        'E-commerce Platforms (Shopify, WooCommerce, Daraz): To retrieve order records and update inventory levels.',
        'Courier Services (Pathao, Steadfast, RedX): To submit recipient delivery details for parcel pickup and tracking.',
      ],
    ),
    PolicySectionItem(
      number: '05',
      title: 'Data Retention & Merchant Rights',
      description:
          'Workspace administrators have full ownership and sovereign control over their customer conversation records:',
      bulletPoints: [
        'You can request a complete export of your customer data and chat transcripts in JSON or CSV format.',
        'You may request permanent deletion of your workspace data upon account cancellation.',
        'Archived conversations are automatically retained according to your workspace SLA retention preferences.',
      ],
    ),
    PolicySectionItem(
      number: '06',
      title: 'Contact Our Data Protection Office',
      description:
          'If you have questions, regulatory compliance requests, or wish to exercise your data rights, please contact our privacy compliance team directly at privacy@setuops.com.',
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
                          'Privacy Policy',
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
                            Icons.shield_outlined,
                            color: const Color(0xFF06DEB7),
                            size: 18.sp,
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Expanded(
                            child: Text(
                              'Effective: October 2026 • Version 1.2 (Active)',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF06DEB7),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),

                    // Intro Summary
                    Text(
                      'At SetuChat, we are committed to upholding transparency and safeguarding your personal and business communication data. This policy outlines how your information is gathered, protected, and utilized.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.72),
                        height: 1.5,
                      ),
                    ),
                    UIHelper.verticalSpace(20.h),

                    // Policy Sections (Ready for API array mapping)
                    ...List.generate(
                      _policySections.length,
                      (index) => _buildSectionCard(_policySections[index]),
                    ),

                    UIHelper.verticalSpace(12.h),

                    // Support Notice Banner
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
                            'Questions regarding data privacy?',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            'Contact our Data Protection Officer at privacy@setuops.com for any inquiries regarding GDPR, local compliance, or deletion requests.',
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

  Widget _buildSectionCard(PolicySectionItem item) {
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
                  color: const Color(0xFF06DEB7).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  item.number,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF06DEB7),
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
                          color: Color(0xFF06DEB7),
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
