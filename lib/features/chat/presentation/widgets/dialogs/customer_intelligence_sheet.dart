import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../../../inbox/models/inbox_conversation_model.dart';
import '../../../view_models/chat_view_model.dart';
import 'book_appointment_dialog.dart';
import 'create_order_dialog.dart';

class CustomerIntelligenceSheet extends StatefulWidget {
  final ChatViewModel viewModel;

  const CustomerIntelligenceSheet({
    super.key,
    required this.viewModel,
  });

  static Future<void> show(BuildContext context, ChatViewModel viewModel) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.65),
      builder: (ctx) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: CustomerIntelligenceSheet(viewModel: viewModel),
        );
      },
    );
  }

  @override
  State<CustomerIntelligenceSheet> createState() => _CustomerIntelligenceSheetState();
}

class _CustomerIntelligenceSheetState extends State<CustomerIntelligenceSheet> {
  bool _isRegenerating = false;
  int _currentSummaryIndex = 0;

  final List<String> _aiSummaries = const [
    'The customer inquired about a service related to writing a paper, and the AI clarified that a specific service, "Agri Research paper," is out of stock, prompting further clarification from the customer.',
    'Customer is interested in bulk document printing (A4 & Legal). They asked about turnaround time and delivery options in Dhaka. Recommended Express same-day dispatch.',
    'VIP customer following up on an ongoing stationery requisition. Verified order history, confirmed delivery address at Mirpur 1, and offered volume discount.',
    'Lead generated via social channels. Inquired about salon & grooming packages. High intent to schedule an appointment for the upcoming weekend.',
  ];

  void _onRegenerateSummary() async {
    if (_isRegenerating) return;
    setState(() {
      _isRegenerating = true;
    });

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;

    setState(() {
      _currentSummaryIndex = (_currentSummaryIndex + 1) % _aiSummaries.length;
      _isRegenerating = false;
    });
  }

  String _getPlatformButtonText(ChannelType platform) {
    switch (platform) {
      case ChannelType.facebook:
        return 'Visit Facebook Profile';
      case ChannelType.instagram:
        return 'Visit Instagram Profile';
      case ChannelType.whatsapp:
        return 'Open WhatsApp Chat';
      case ChannelType.webchat:
        return 'Visit Web Profile';
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.viewModel.customerProfile;
    final isAppointment = widget.viewModel.isAppointment;

    // Check for recent bookings or orders from the chat history
    final recentBookingsOrOrders = widget.viewModel.messages
        .where((m) =>
            m.text.startsWith('📦 Order Created!') ||
            m.text.startsWith('📅 Appointment Booked!'))
        .toList();

    return Container(
      constraints: BoxConstraints(
        maxHeight: 0.82.sh,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF091420),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        border: Border.all(color: const Color(0xFF14304C), width: 1.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.7),
            blurRadius: 25,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Pill Drag Handle
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 10.h, bottom: 6.h),
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),

            // Header (Customer Intelligence, NO CROSS ICON)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    color: const Color(0xFF00E5FF),
                    size: 20.sp,
                  ),
                  UIHelper.horizontalSpace(8.w),
                  Expanded(
                    child: Text(
                      'Customer Intelligence',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(color: Color(0xFF11263C), height: 1),

            // Scrollable Content
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. BOOKING ACTIONS / ORDER ACTIONS
                    _buildSectionHeader(
                        isAppointment ? 'BOOKING ACTIONS' : 'ORDER ACTIONS'),
                    UIHelper.verticalSpace(8.h),
                    _buildActionButton(context, isAppointment),

                    UIHelper.verticalSpace(18.h),
                    const Divider(color: Color(0xFF11263C), height: 1),
                    UIHelper.verticalSpace(14.h),

                    // 2. CONTACT DETAILS + CRM Profile Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSectionHeader('CONTACT DETAILS'),
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Opening CRM Profile for ${profile.name}...',
                                  style: const TextStyle(fontFamily: 'Poppins'),
                                ),
                                duration: const Duration(seconds: 1),
                                backgroundColor: const Color(0xFF0C243C),
                              ),
                            );
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'CRM Profile',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00A3FF),
                                ),
                              ),
                              UIHelper.horizontalSpace(3.w),
                              Icon(
                                Icons.open_in_new_rounded,
                                size: 12.sp,
                                color: const Color(0xFF00A3FF),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(10.h),

                    // Contact Rows
                    _buildContactItem(Icons.person_outline_rounded, profile.name),
                    UIHelper.verticalSpace(8.h),
                    _buildContactItem(Icons.phone_outlined, profile.customerId),
                    UIHelper.verticalSpace(8.h),
                    _buildContactItem(Icons.location_on_outlined, profile.location),

                    UIHelper.verticalSpace(12.h),

                    // Visit Platform Profile Button
                    _buildVisitProfileButton(context, profile.platform, profile.name),

                    UIHelper.verticalSpace(18.h),
                    const Divider(color: Color(0xFF11263C), height: 1),
                    UIHelper.verticalSpace(14.h),

                    // 3. AI SUMMARY + Regenerate Action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSectionHeader('AI SUMMARY'),
                        GestureDetector(
                          onTap: _onRegenerateSummary,
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              RotationTransition(
                                turns: AlwaysStoppedAnimation(
                                    _isRegenerating ? 0.5 : 0.0),
                                child: Icon(
                                  Icons.refresh_rounded,
                                  size: 13.sp,
                                  color: const Color(0xFF00E5FF),
                                ),
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Text(
                                _isRegenerating ? 'Generating...' : 'Regenerate',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF00E5FF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(8.h),

                    // AI Summary Card
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: double.infinity,
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C1927),
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: const Color(0xFF173554),
                          width: 1.r,
                        ),
                      ),
                      child: Text(
                        _aiSummaries[_currentSummaryIndex],
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          color: Colors.white.withValues(alpha: 0.9),
                          height: 1.45,
                        ),
                      ),
                    ),

                    UIHelper.verticalSpace(18.h),
                    const Divider(color: Color(0xFF11263C), height: 1),
                    UIHelper.verticalSpace(14.h),

                    // 4. RECENT BOOKINGS & APPOINTMENTS
                    _buildSectionHeader(isAppointment
                        ? 'RECENT BOOKINGS & APPOINTMENTS'
                        : 'RECENT ORDERS'),
                    UIHelper.verticalSpace(8.h),

                    if (recentBookingsOrOrders.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Text(
                          isAppointment
                              ? 'No bookings or appointments found'
                              : 'No past orders found',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontStyle: FontStyle.italic,
                            fontSize: 11.5.sp,
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                      )
                    else
                      ...recentBookingsOrOrders.map((msg) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0C1927),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFF173554),
                              width: 1.r,
                            ),
                          ),
                          child: Text(
                            msg.text,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              color: Colors.white.withValues(alpha: 0.85),
                              height: 1.4,
                            ),
                          ),
                        );
                      }),

                    UIHelper.verticalSpace(14.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 10.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white.withValues(alpha: 0.5),
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, bool isAppointment) {
    final label =
        isAppointment ? 'Book Service / Appointment' : 'Create New Order';
    final icon =
        isAppointment ? Icons.event_available_rounded : Icons.shopping_bag_outlined;
    final color =
        isAppointment ? const Color(0xFF00E676) : const Color(0xFF00A3FF);

    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        if (isAppointment) {
          BookAppointmentDialog.show(context, widget.viewModel);
        } else {
          CreateOrderDialog.show(context, widget.viewModel);
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 11.h),
        decoration: BoxDecoration(
          color: isAppointment ? const Color(0xFF062B1E) : const Color(0xFF09253F),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: color.withValues(alpha: 0.5),
            width: 1.2.r,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16.sp),
            UIHelper.horizontalSpace(8.w),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 15.sp,
          color: Colors.white.withValues(alpha: 0.6),
        ),
        UIHelper.horizontalSpace(10.w),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVisitProfileButton(
    BuildContext context,
    ChannelType platform,
    String customerName,
  ) {
    final title = _getPlatformButtonText(platform);

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Opening $title for $customerName...',
              style: const TextStyle(fontFamily: 'Poppins'),
            ),
            duration: const Duration(seconds: 1),
            backgroundColor: const Color(0xFF0C243C),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0A223B),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: const Color(0xFF14518C).withValues(alpha: 0.7),
            width: 1.r,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.open_in_new_rounded,
              color: const Color(0xFF00A3FF),
              size: 14.sp,
            ),
            UIHelper.horizontalSpace(6.w),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF00A3FF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
