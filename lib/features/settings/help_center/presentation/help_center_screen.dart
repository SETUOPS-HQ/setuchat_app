import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

/// Data model representing a help center category or FAQ item.
/// Structured so that dynamic API responses can easily populate it.
class HelpFaqItem {
  final String question;
  final String answer;
  final String category;

  const HelpFaqItem({
    required this.question,
    required this.answer,
    required this.category,
  });
}

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int? _expandedIndex;

  // Placeholder static data to be replaced with API response later
  final List<HelpFaqItem> _faqList = const [
    HelpFaqItem(
      category: 'Channels',
      question: 'How do I connect Facebook Messenger & WhatsApp?',
      answer:
          'Navigate to Settings > Channel Integrations. Click "Connect Page" for Messenger or "Connect Number" for WhatsApp Business API. Authorize your Meta business account to start routing messages.',
    ),
    HelpFaqItem(
      category: 'AI Bot',
      question: 'How do I customize AI automated replies and bot prompts?',
      answer:
          'Open Settings > Automation & Workflows. You can configure AI Response Delay, Confidence Threshold, and toggle smart off-hours auto replies or human escalation triggers.',
    ),
    HelpFaqItem(
      category: 'E-commerce',
      question: 'How do I synchronize my Shopify or WooCommerce catalog?',
      answer:
          'Go to Settings > E-commerce Integrations. Select your store platform, paste your Store URL and Admin Access Token, then tap Connect. Product sync runs automatically every 15 minutes.',
    ),
    HelpFaqItem(
      category: 'Courier',
      question: 'How does 1-click courier dispatch work?',
      answer:
          'Connect your Steadfast, Pathao, or RedX API credentials under Courier Integrations. In any customer conversation, tap "Quick Order" to automatically book parcels with weight and tracking.',
    ),
    HelpFaqItem(
      category: 'Billing',
      question: 'How can I upgrade or renew my subscription plan?',
      answer:
          'Visit Settings > Billing & Payments. Choose between Starter, Pro, or Enterprise plans, and complete payment using bKash, Nagad, or credit card for instant activation.',
    ),
    HelpFaqItem(
      category: 'Team',
      question: 'How do I invite agents and assign specific roles?',
      answer:
          'Go to Settings > Team Management. Tap "Invite Teammate", enter their email address, and select a role (Admin, Manager, or Support Agent) to manage permissions.',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HelpFaqItem> get _filteredFaqs {
    if (_searchQuery.trim().isEmpty) return _faqList;
    final query = _searchQuery.toLowerCase();
    return _faqList
        .where(
          (faq) =>
              faq.question.toLowerCase().contains(query) ||
              faq.answer.toLowerCase().contains(query) ||
              faq.category.toLowerCase().contains(query),
        )
        .toList();
  }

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
                          'Help Center',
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
                    // Search Bar
                    _buildSearchBar(),
                    UIHelper.verticalSpace(20.h),

                    // Quick Contact Channels
                    _buildQuickContactRow(),
                    UIHelper.verticalSpace(24.h),

                    // Section Title: Frequently Asked Questions
                    Text(
                      'FREQUENTLY ASKED QUESTIONS',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF7C90A2),
                        letterSpacing: 1.1,
                      ),
                    ),
                    UIHelper.verticalSpace(4.h),
                    Text(
                      'Common questions and answers regarding workspace setup and features.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),

                    // FAQ Accordion Cards
                    ...List.generate(_filteredFaqs.length, (index) {
                      final item = _filteredFaqs[index];
                      final isExpanded = _expandedIndex == index;
                      return _buildFaqCard(item, index, isExpanded);
                    }),

                    if (_filteredFaqs.isEmpty)
                      Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 32.h),
                          child: Text(
                            'No help articles found matching "$_searchQuery"',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.sp,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ),

                    UIHelper.verticalSpace(24.h),

                    // Contact Support Banner Card
                    _buildSupportFooterCard(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.9.r,
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) {
          setState(() {
            _searchQuery = val;
            _expandedIndex = null;
          });
        },
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.5.sp,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          hintText: 'Search help topics, FAQs or guides...',
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            color: Colors.white.withValues(alpha: 0.4),
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: const Color(0xFF00B4FF),
            size: 20.sp,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear_rounded,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: 18.sp,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                      _expandedIndex = null;
                    });
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 14.h,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickContactRow() {
    return Row(
      children: [
        Expanded(
          child: _buildContactChannelCard(
            icon: Icons.mail_outline_rounded,
            title: 'Email',
            subtitle: 'support@setuops.com',
            iconColor: const Color(0xFF00B4FF),
          ),
        ),
        UIHelper.horizontalSpace(10.w),
        Expanded(
          child: _buildContactChannelCard(
            icon: Icons.menu_book_rounded,
            title: 'Docs',
            subtitle: 'docs.setuops.com',
            iconColor: const Color(0xFF00E5A3),
          ),
        ),
        UIHelper.horizontalSpace(10.w),
        Expanded(
          child: _buildContactChannelCard(
            icon: Icons.headset_mic_outlined,
            title: '24/7 Desk',
            subtitle: 'Live Tickets',
            iconColor: const Color(0xFFFFB800),
          ),
        ),
      ],
    );
  }

  Widget _buildContactChannelCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.9.r,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 20.sp),
          UIHelper.verticalSpace(6.h),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(2.h),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqCard(HelpFaqItem item, int index, bool isExpanded) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isExpanded
              ? const Color(0xFF00B4FF).withValues(alpha: 0.5)
              : const Color(0xFF14273E),
          width: 0.9.r,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14.r),
          onTap: () {
            setState(() {
              _expandedIndex = isExpanded ? null : index;
            });
          },
          child: Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00B4FF).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        item.category.toUpperCase(),
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00B4FF),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Expanded(
                      child: Text(
                        item.question,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.5.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.35,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(6.w),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: Colors.white.withValues(alpha: 0.6),
                      size: 20.sp,
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  UIHelper.verticalSpace(10.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.05),
                      ),
                    ),
                    child: Text(
                      item.answer,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.78),
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSupportFooterCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0C243B),
            const Color(0xFF081422),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF00B4FF).withValues(alpha: 0.3),
          width: 0.9.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B4FF).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.support_agent_rounded,
                  color: const Color(0xFF00B4FF),
                  size: 22.sp,
                ),
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Still need help?',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Our technical team is available 24/7.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(14.h),
          SizedBox(
            width: double.infinity,
            height: 42.h,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: const Color(0xFF0C243B),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: const BorderSide(
                        color: Color(0xFF00B4FF),
                        width: 0.8,
                      ),
                    ),
                    content: Text(
                      'Support ticket channel: support@setuops.com',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              },
              icon: Icon(Icons.send_rounded, size: 16.sp, color: Colors.white),
              label: Text(
                'Contact Support Team',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00B4FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
