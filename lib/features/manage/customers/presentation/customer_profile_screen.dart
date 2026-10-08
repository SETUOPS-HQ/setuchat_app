import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../chat/models/chat_message_model.dart';
import '../../../inbox/models/inbox_conversation_model.dart';
import '../models/customer_model.dart';
import '../view_models/customers_view_model.dart';
import 'widgets/add_customer_dialog.dart';
import 'widgets/conversation_thread_card.dart';

class CustomerProfileScreen extends StatelessWidget {
  final CustomerModel? customer;
  final CustomersViewModel? viewModel;

  const CustomerProfileScreen({
    super.key,
    this.customer,
    this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    CustomersViewModel? vm;
    try {
      vm = context.read<CustomersViewModel>();
    } catch (_) {}

    vm ??= viewModel ??
        (locator.isRegistered<CustomersViewModel>()
            ? locator<CustomersViewModel>()
            : CustomersViewModel());

    return ChangeNotifierProvider<CustomersViewModel>.value(
      value: vm,
      child: _CustomerProfileScreenContent(customer: customer),
    );
  }
}

class _CustomerProfileScreenContent extends StatefulWidget {
  final CustomerModel? customer;

  const _CustomerProfileScreenContent({
    this.customer,
  });

  @override
  State<_CustomerProfileScreenContent> createState() =>
      _CustomerProfileScreenContentState();
}

class _CustomerProfileScreenContentState
    extends State<_CustomerProfileScreenContent> {
  late String _selectedChannelFilter;
  CustomerModel? _currentCustomer;

  final List<String> _channelFilters = const [
    'All',
    'WhatsApp',
    'Facebook',
    'Instagram',
    'Web Chat',
  ];

  @override
  void initState() {
    super.initState();
    _selectedChannelFilter = 'All';
    _currentCustomer = widget.customer;
  }

  ChannelType _mapChannelToChannelType(CustomerChannel channel) {
    switch (channel) {
      case CustomerChannel.facebook:
        return ChannelType.facebook;
      case CustomerChannel.whatsApp:
        return ChannelType.whatsapp;
      case CustomerChannel.instagram:
        return ChannelType.instagram;
      case CustomerChannel.webChat:
      case CustomerChannel.webWidget:
        return ChannelType.webchat;
    }
  }

  void _onOpenInInbox(CustomerModel customer) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.inboxScreen,
      (route) => false,
    );
  }

  void _onSearchSocial(String name, CustomerChannel channel) {
    Clipboard.setData(ClipboardData(text: name));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0F263E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Color(0xFF0091FF), width: 1),
        ),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.search_rounded, color: const Color(0xFF00B4FF), size: 16.sp),
            UIHelper.horizontalSpace(8.w),
            Expanded(
              child: Text(
                'Searching "$name" on ${channel.label}... Query copied.',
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

  void _showDeleteConfirmation(
    BuildContext context,
    CustomersViewModel viewModel,
    CustomerModel customer,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0C141F),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1B2D42), width: 1),
        ),
        title: Text(
          'Delete Customer',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "${customer.name}"? This action cannot be undone.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white70,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                color: Colors.white60,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              viewModel.deleteCustomer(customer.id);
              Navigator.of(ctx).pop();
              Navigator.of(context).pop(); // Go back to customers list
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53935),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Delete',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CustomersViewModel>();

    // Resolve up-to-date customer from viewModel if available
    final customer = _currentCustomer != null
        ? viewModel.allCustomers.firstWhere(
            (c) => c.id == _currentCustomer!.id,
            orElse: () => _currentCustomer!,
          )
        : (viewModel.allCustomers.isNotEmpty
            ? viewModel.allCustomers.first
            : null);

    if (customer == null) {
      return Scaffold(
        backgroundColor: AppColors.scaffoldColor,
        body: SafeArea(
          child: Center(
            child: Text(
              'Customer profile not found',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14.sp,
                color: Colors.white70,
              ),
            ),
          ),
        ),
      );
    }

    // Filter conversations
    final conversations = customer.conversations.where((thread) {
      if (_selectedChannelFilter == 'All') return true;
      if (_selectedChannelFilter == 'Web Chat') {
        return thread.channel == CustomerChannel.webChat ||
            thread.channel == CustomerChannel.webWidget;
      }
      return thread.channel.label.toLowerCase() ==
          _selectedChannelFilter.toLowerCase();
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Navigation Bar: Back to Customers + Right Actions
              _buildTopBar(context, viewModel, customer),

              UIHelper.verticalSpace(14.h),

              // 2. Customer Hero Profile Card
              _buildHeroProfileCard(context, customer),

              UIHelper.verticalSpace(20.h),

              // 3. Conversation History Section
              _buildConversationHistorySection(context, customer, conversations),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    CustomersViewModel viewModel,
    CustomerModel customer,
  ) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 20.sp,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        UIHelper.horizontalSpace(12.w),
        Expanded(
          child: Text(
            'Customer Profile',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
        ),
        UIHelper.horizontalSpace(8.w),

        // Right Actions: Refresh, Edit, Delete
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Refresh button
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: const Color(0xFF0B1927),
                    content: Text(
                      'Customer profile updated',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: Colors.white,
                      ),
                    ),
                    duration: const Duration(milliseconds: 1200),
                  ),
                );
              },
              tooltip: 'Refresh',
              icon: Icon(
                Icons.refresh_rounded,
                color: Colors.white70,
                size: 18.sp,
              ),
              constraints: const BoxConstraints(),
              padding: EdgeInsets.all(7.r),
            ),

            UIHelper.horizontalSpace(4.w),

            // Edit Profile
            IconButton(
              onPressed: () {
                AddCustomerDialog.show(
                  context,
                  viewModel,
                  existingCustomer: customer,
                );
              },
              tooltip: 'Edit Profile',
              icon: Icon(
                Icons.edit_outlined,
                color: const Color(0xFF00B4FF),
                size: 18.sp,
              ),
              constraints: const BoxConstraints(),
              padding: EdgeInsets.all(7.r),
            ),

            UIHelper.horizontalSpace(4.w),

            // Delete Button
            IconButton(
              onPressed: () =>
                  _showDeleteConfirmation(context, viewModel, customer),
              tooltip: 'Delete Customer',
              icon: Icon(
                Icons.delete_outline_rounded,
                color: const Color(0xFFFF5252),
                size: 18.sp,
              ),
              constraints: const BoxConstraints(),
              padding: EdgeInsets.all(7.r),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroProfileCard(BuildContext context, CustomerModel customer) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF08121D),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF172B40),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: Avatar with Channel Badge + Name, VIP, Phone
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar with overlapping Facebook / Channel badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 52.r,
                    height: 52.r,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D253D),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: const Color(0xFF183B5E),
                        width: 1.2.r,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      customer.name.isNotEmpty
                          ? customer.name[0].toUpperCase()
                          : 'C',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF00B4FF),
                      ),
                    ),
                  ),

                  // Small Channel Badge overlapping bottom right
                  Positioned(
                    bottom: -3.h,
                    right: -3.w,
                    child: Container(
                      width: 20.r,
                      height: 20.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1877F2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF08121D),
                          width: 2.r,
                        ),
                      ),
                      child: Icon(
                        customer.channel == CustomerChannel.facebook
                            ? Icons.share_rounded
                            : Icons.language_rounded,
                        color: Colors.white,
                        size: 10.sp,
                      ),
                    ),
                  ),
                ],
              ),

              UIHelper.horizontalSpace(12.w),

              // Name, VIP Tier Pill, Phone/Identifier
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            customer.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16.5.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF09283E),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: const Color(0xFF0F5382),
                              width: 0.8.r,
                            ),
                          ),
                          child: Text(
                            customer.vipTier.label,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF00B4FF),
                            ),
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(4.h),

                    // Phone / ID Row
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          color: Colors.white.withValues(alpha: 0.50),
                          size: 13.sp,
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Expanded(
                          child: Text(
                            customer.identifier,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              color: Colors.white.withValues(alpha: 0.65),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          // Social Search CTA button: Full width
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _onSearchSocial(customer.name, customer.channel),
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF071523),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: const Color(0xFF16324D),
                    width: 0.9.r,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      color: const Color(0xFF00B4FF),
                      size: 14.sp,
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Expanded(
                      child: Text(
                        'Search "${customer.name}" on ${customer.channel.label}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(4.w),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white.withValues(alpha: 0.35),
                      size: 11.sp,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Segment Tags
          if (customer.tags.isNotEmpty) ...[
            UIHelper.verticalSpace(10.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: customer.tags.map((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0C243B),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: const Color(0xFF163F66),
                      width: 0.8.r,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.label_outline_rounded,
                        color: const Color(0xFF00B4FF),
                        size: 11.sp,
                      ),
                      UIHelper.horizontalSpace(4.w),
                      Text(
                        tag,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF7DD3FC),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],

          UIHelper.verticalSpace(14.h),
          const Divider(color: Color(0xFF132435), height: 1),
          UIHelper.verticalSpace(12.h),

          // 3 Info Cards:
          // Row 1: Source Channel & Location
          Row(
            children: [
              // Card 1: Source Channel
              Expanded(
                child: _buildMetricTile(
                  icon: Icons.share_rounded,
                  iconColor: const Color(0xFF1877F2),
                  title: 'Source Channel',
                  value: customer.channel.label,
                  valueColor: Colors.white,
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              // Card 2: Location
              Expanded(
                child: _buildMetricTile(
                  icon: Icons.location_on_rounded,
                  iconColor: const Color(0xFF00B4FF),
                  title: 'Location',
                  value: customer.location,
                  valueColor: Colors.white,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Card 3: Total Orders / LTV (Full-width highlight card)
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF071C22), Color(0xFF05141E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: const Color(0xFF00C49F).withValues(alpha: 0.35),
                width: 0.9.r,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E5A3).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    color: const Color(0xFF00E5A3),
                    size: 16.sp,
                  ),
                ),
                UIHelper.horizontalSpace(10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Orders / LTV',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.60),
                        ),
                      ),
                      UIHelper.verticalSpace(2.h),
                      Text(
                        '${customer.totalOrders} orders • ${customer.lifetimeValue}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00E5A3),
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

  Widget _buildMetricTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required Color valueColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF06121E),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF14273A),
          width: 0.9.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(5.r),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Icon(icon, color: iconColor, size: 12.sp),
              ),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(6.h),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConversationHistorySection(
    BuildContext context,
    CustomerModel customer,
    List<CustomerConversationThread> conversations,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title & Filter Chips
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(
                  'Conversation History',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0091FF),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${customer.conversations.length}',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        UIHelper.verticalSpace(3.h),

        Text(
          'All active and historical chat threads across connected channels',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.sp,
            color: Colors.white.withValues(alpha: 0.50),
          ),
        ),

        UIHelper.verticalSpace(12.h),

        // Channel Filter Chips (All, WhatsApp, Facebook, Instagram, Web Chat)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: _channelFilters.map((filter) {
              final isSelected = _selectedChannelFilter == filter;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() => _selectedChannelFilter = filter);
                    },
                    borderRadius: BorderRadius.circular(20.r),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0091FF)
                            : const Color(0xFF0A1522),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0091FF)
                              : const Color(0xFF172B40),
                          width: 1.r,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: const Color(0xFF0091FF)
                                      .withValues(alpha: 0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        filter,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.70),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        UIHelper.verticalSpace(14.h),

        // Conversations List or Empty State
        if (conversations.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: const Color(0xFF08121D),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: const Color(0xFF172B40),
                width: 1.r,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: Colors.white24,
                  size: 28.sp,
                ),
                UIHelper.verticalSpace(8.h),
                Text(
                  'No conversations for "$_selectedChannelFilter"',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          )
        else
          ...conversations.map((thread) {
            return ConversationThreadCard(
              thread: thread,
              onOpenInInbox: () => _onOpenInInbox(customer),
            );
          }),
      ],
    );
  }
}
