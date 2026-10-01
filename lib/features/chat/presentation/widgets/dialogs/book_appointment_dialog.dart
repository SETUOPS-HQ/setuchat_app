import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../../view_models/chat_view_model.dart';

class ServiceItemData {
  String? serviceName;
  int price;
  int sessions;

  ServiceItemData({
    this.serviceName,
    this.price = 0,
    this.sessions = 1,
  });
}

class BookAppointmentDialog extends StatefulWidget {
  final ChatViewModel viewModel;

  const BookAppointmentDialog({
    super.key,
    required this.viewModel,
  });

  static Future<void> show(BuildContext context, ChatViewModel viewModel) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.65),
      builder: (ctx) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: BookAppointmentDialog(viewModel: viewModel),
        );
      },
    );
  }

  @override
  State<BookAppointmentDialog> createState() => _BookAppointmentDialogState();
}

class _BookAppointmentDialogState extends State<BookAppointmentDialog> {
  late TextEditingController _clientNameController;
  late TextEditingController _clientPhoneController;
  late TextEditingController _notesController;
  late TextEditingController _discountController;
  late TextEditingController _internalNotesController;

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String _selectedTimeSlot = '10:00 AM - 11:00 AM';

  final List<String> _availableTimeSlots = const [
    '10:00 AM - 11:00 AM',
    '11:30 AM - 12:30 PM',
    '02:00 PM - 03:00 PM',
    '04:00 PM - 05:00 PM',
    '06:30 PM - 07:30 PM',
  ];

  final List<Map<String, dynamic>> _availableServices = const [
    {'name': 'Deluxe Hair Styling & Grooming', 'price': 1200},
    {'name': 'Spa Facial & Rejuvenation', 'price': 850},
    {'name': 'VIP Consultation Session', 'price': 500},
    {'name': 'Full Service Grooming Package', 'price': 2200},
    {'name': 'Bridal & Party Makeover Premium', 'price': 3500},
  ];

  final List<ServiceItemData> _services = [];

  @override
  void initState() {
    super.initState();
    final profile = widget.viewModel.customerProfile;
    _clientNameController = TextEditingController(text: profile.name);
    _clientPhoneController = TextEditingController(text: profile.customerId);
    _notesController = TextEditingController();
    _discountController = TextEditingController(text: '0');
    _internalNotesController = TextEditingController();

    // Start with 1 empty service row
    _services.add(ServiceItemData(serviceName: null, price: 0, sessions: 1));

    _discountController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _clientPhoneController.dispose();
    _notesController.dispose();
    _discountController.dispose();
    _internalNotesController.dispose();
    super.dispose();
  }

  int get _subtotal {
    return _services.fold(0, (sum, item) => sum + (item.price * item.sessions));
  }

  int get _discount {
    return int.tryParse(_discountController.text.trim()) ?? 0;
  }

  int get _totalPayable {
    final total = _subtotal - _discount;
    return total < 0 ? 0 : total;
  }

  bool get _isConfirmEnabled {
    return _services.any((item) => item.serviceName != null && item.sessions > 0);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF0075FF),
              onPrimary: Colors.white,
              surface: Color(0xFF0D1826),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  void _onConfirmBooking() {
    if (!_isConfirmEnabled) return;

    final selectedServicesSummary = _services
        .where((s) => s.serviceName != null)
        .map((s) => '${s.serviceName} (${s.sessions} session${s.sessions > 1 ? 's' : ''})')
        .join(', ');

    final notesText = _notesController.text.trim().isNotEmpty
        ? '• Notes: ${_notesController.text.trim()}\n'
        : '';

    final confirmationMsg =
        '📅 Appointment Booked!\n'
        '• Services: $selectedServicesSummary\n'
        '• Client: ${_clientNameController.text.trim()} (${_clientPhoneController.text.trim()})\n'
        '• Date & Time: ${_formatDate(_selectedDate)} at $_selectedTimeSlot\n'
        '$notesText'
        '• Total Payable: ৳$_totalPayable';

    widget.viewModel.sendMessage(confirmationMsg);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.h),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.68.sh,
          maxWidth: 400.w,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0C131D),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: const Color(0xFF1E2E42),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Header (Green calendar icon + Title, NO CROSS ICON)
            _buildHeader(),

            const Divider(color: Color(0xFF1A2838), height: 1),

            // 2. Scrollable Body
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // A. Services Section
                    _buildSectionHeader('SERVICES'),
                    UIHelper.verticalSpace(8.h),
                    ..._services.asMap().entries.map((entry) {
                      return _buildServiceItemRow(entry.key, entry.value);
                    }),
                    UIHelper.verticalSpace(8.h),
                    _buildAddAnotherServiceButton(),

                    UIHelper.verticalSpace(16.h),

                    // B. Client Details Section (Single line with ellipsis, vertically centered)
                    _buildSectionHeader('CLIENT DETAILS'),
                    UIHelper.verticalSpace(8.h),
                    _CustomerDetailField(controller: _clientNameController, hint: 'Client Name'),
                    UIHelper.verticalSpace(8.h),
                    _CustomerDetailField(controller: _clientPhoneController, hint: 'Phone / ID', keyboardType: TextInputType.phone),

                    UIHelper.verticalSpace(16.h),

                    // C. Appointment Date & Time Slot Row
                    Row(
                      children: [
                        // Date Picker Field
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubHeader('Appointment Date'),
                              UIHelper.verticalSpace(4.h),
                              GestureDetector(
                                onTap: _pickDate,
                                behavior: HitTestBehavior.opaque,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 9.h),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF101924),
                                    borderRadius: BorderRadius.circular(8.r),
                                    border: Border.all(color: const Color(0xFF1B293A), width: 1.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _formatDate(_selectedDate),
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11.5.sp,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        color: Colors.white.withValues(alpha: 0.6),
                                        size: 14.sp,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        UIHelper.horizontalSpace(10.w),

                        // Time Slot Dropdown
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubHeader('Time Slot'),
                              UIHelper.verticalSpace(4.h),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF101924),
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(color: const Color(0xFF1B293A), width: 1.r),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _selectedTimeSlot,
                                    dropdownColor: const Color(0xFF0C1624),
                                    isExpanded: true,
                                    icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white.withValues(alpha: 0.7), size: 16.sp),
                                    items: _availableTimeSlots.map((slot) {
                                      return DropdownMenuItem<String>(
                                        value: slot,
                                        child: Text(
                                          slot,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 10.5.sp,
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() {
                                          _selectedTimeSlot = val;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(14.h),

                    // D. Client Requirements / Notes
                    _buildSubHeader('Client Requirements / Notes'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextField(
                      _notesController,
                      'Service requirements, location or online meeting link notes...',
                      null,
                      maxLines: 3,
                    ),

                    UIHelper.verticalSpace(14.h),

                    // E. Discount & Internal Notes Row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubHeader('Discount (৳)'),
                              UIHelper.verticalSpace(4.h),
                              _buildNumberField(_discountController),
                            ],
                          ),
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubHeader('Internal Notes'),
                              UIHelper.verticalSpace(4.h),
                              _buildTextField(_internalNotesController, 'Optional note', null),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(16.h),

                    // F. Summary Card
                    _buildSummaryCard(),

                    UIHelper.verticalSpace(16.h),

                    // G. Confirm & Schedule Booking Button
                    _buildConfirmButton(),

                    UIHelper.verticalSpace(6.h),

                    // H. Cancel Text Button
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                        ),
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

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Icon(
            Icons.event_available_rounded,
            color: const Color(0xFF00E676),
            size: 20.sp,
          ),
          UIHelper.horizontalSpace(8.w),
          Expanded(
            child: Text(
              'Book Service / Appointment',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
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

  Widget _buildSubHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 9.5.sp,
        fontWeight: FontWeight.w500,
        color: Colors.white.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildServiceItemRow(int index, ServiceItemData item) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color(0xFF101924),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: item.serviceName != null
              ? const Color(0xFF0075FF).withValues(alpha: 0.7)
              : const Color(0xFF1B293A),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Service Dropdown
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              color: const Color(0xFF091019),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0xFF1F3145), width: 1.r),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: item.serviceName,
                hint: Text(
                  'Select service offering...',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                ),
                dropdownColor: const Color(0xFF0C1624),
                isExpanded: true,
                icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white.withValues(alpha: 0.7), size: 18.sp),
                items: _availableServices.map((s) {
                  return DropdownMenuItem<String>(
                    value: s['name'] as String,
                    child: Text(
                      '${s['name']} (৳${s['price']})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        color: Colors.white,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val == null) return;
                  final match = _availableServices.firstWhere((s) => s['name'] == val);
                  setState(() {
                    item.serviceName = val;
                    item.price = match['price'] as int;
                  });
                },
              ),
            ),
          ),

          UIHelper.verticalSpace(8.h),

          // 2. Sessions / Qty & Subtotal Row
          Row(
            children: [
              // Stepper
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSubHeader('Sessions / Qty'),
                  UIHelper.verticalSpace(2.h),
                  Container(
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF091019),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(color: const Color(0xFF1F3145), width: 1.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(minWidth: 26.w, minHeight: 32.h),
                          icon: Icon(Icons.remove, color: Colors.white.withValues(alpha: 0.7), size: 14.sp),
                          onPressed: item.sessions > 1
                              ? () {
                                  setState(() {
                                    item.sessions--;
                                  });
                                }
                              : null,
                        ),
                        Container(
                          width: 28.w,
                          alignment: Alignment.center,
                          child: Text(
                            '${item.sessions}',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(minWidth: 26.w, minHeight: 32.h),
                          icon: Icon(Icons.add, color: Colors.white.withValues(alpha: 0.7), size: 14.sp),
                          onPressed: () {
                            setState(() {
                              item.sessions++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              UIHelper.horizontalSpace(16.w),

              // Subtotal
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSubHeader('Subtotal'),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    '৳${item.price * item.sessions}',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF00E676),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Delete button if more than 1 service
              if (_services.length > 1)
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded, color: const Color(0xFFFF5252), size: 18.sp),
                  onPressed: () {
                    setState(() {
                      _services.removeAt(index);
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddAnotherServiceButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _services.add(ServiceItemData(serviceName: null, price: 0, sessions: 1));
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 9.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF0C1622),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: const Color(0xFF1B2E42),
            width: 1.r,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: Colors.white.withValues(alpha: 0.7), size: 14.sp),
            UIHelper.horizontalSpace(4.w),
            Text(
              'Add another service',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    IconData? prefixIcon, {
    int maxLines = 1,
  }) {
    return Container(
      height: maxLines == 1 ? 38.h : null,
      alignment: maxLines == 1 ? Alignment.centerLeft : null,
      decoration: BoxDecoration(
        color: const Color(0xFF101924),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFF1B293A), width: 1.r),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        textAlignVertical: maxLines == 1 ? TextAlignVertical.center : TextAlignVertical.top,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11.5.sp,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: maxLines == 1 ? 0 : 9.h,
          ),
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.sp,
            color: Colors.white.withValues(alpha: 0.35),
          ),
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: Colors.white.withValues(alpha: 0.4), size: 16.sp)
              : null,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildNumberField(TextEditingController controller) {
    return Container(
      height: 38.h,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color(0xFF101924),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFF1B293A), width: 1.r),
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        maxLines: 1,
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11.5.sp,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFF0B141E),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xFF172638), width: 1.r),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Service Fee Subtotal', '৳$_subtotal', false),
          if (_discount > 0) ...[
            UIHelper.verticalSpace(6.h),
            _buildSummaryRow('Discount', '-৳$_discount', false, color: const Color(0xFFFF5252)),
          ],
          UIHelper.verticalSpace(8.h),
          const Divider(color: Color(0xFF1B293A), height: 1),
          UIHelper.verticalSpace(8.h),
          _buildSummaryRow('Total Payable', '৳$_totalPayable', true, color: const Color(0xFF00E5FF)),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, bool isBold, {Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isBold ? 12.5.sp : 11.sp,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            color: Colors.white.withValues(alpha: isBold ? 0.95 : 0.65),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isBold ? 14.sp : 11.5.sp,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            color: color ?? Colors.white.withValues(alpha: isBold ? 1.0 : 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmButton() {
    return GestureDetector(
      onTap: _isConfirmEnabled ? _onConfirmBooking : null,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _isConfirmEnabled ? const Color(0xFF0A4D7E) : const Color(0xFF0F1E2C),
          gradient: _isConfirmEnabled
              ? const LinearGradient(
                  colors: [Color(0xFF0B63A3), Color(0xFF084877)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : null,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: _isConfirmEnabled
                ? const Color(0xFF147FD1).withValues(alpha: 0.8)
                : const Color(0xFF182838),
            width: 1.r,
          ),
          boxShadow: _isConfirmEnabled
              ? [
                  BoxShadow(
                    color: const Color(0xFF0075FF).withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.event_available_rounded,
              color: _isConfirmEnabled ? Colors.white : Colors.white.withValues(alpha: 0.3),
              size: 16.sp,
            ),
            UIHelper.horizontalSpace(6.w),
            Flexible(
              child: Text(
                'Confirm & Schedule Booking',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w700,
                  color: _isConfirmEnabled ? Colors.white : Colors.white.withValues(alpha: 0.3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomerDetailField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;

  const _CustomerDetailField({
    required this.controller,
    required this.hint,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<_CustomerDetailField> createState() => _CustomerDetailFieldState();
}

class _CustomerDetailFieldState extends State<_CustomerDetailField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
    widget.controller.addListener(_onTextChanged);
  }

  void _onFocusChanged() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _onTextChanged() {
    if (!_isFocused) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    widget.controller.removeListener(_onTextChanged);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!_isFocused) {
          setState(() {
            _isFocused = true;
          });
          _focusNode.requestFocus();
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 38.h,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: const Color(0xFF101924),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: _isFocused
                ? const Color(0xFF0075FF).withValues(alpha: 0.8)
                : const Color(0xFF1B293A),
            width: 1.r,
          ),
        ),
        child: _isFocused
            ? TextField(
                focusNode: _focusNode,
                controller: widget.controller,
                keyboardType: widget.keyboardType,
                maxLines: 1,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  height: 1.2,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: widget.hint,
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                  border: InputBorder.none,
                ),
              )
            : Text(
                widget.controller.text.isEmpty
                    ? widget.hint
                    : widget.controller.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  height: 1.2,
                  color: widget.controller.text.isEmpty
                      ? Colors.white.withValues(alpha: 0.35)
                      : Colors.white,
                ),
              ),
      ),
    );
  }
}
