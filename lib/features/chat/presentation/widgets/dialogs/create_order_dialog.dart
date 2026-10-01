import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../../view_models/chat_view_model.dart';

class OrderItemData {
  String? productName;
  int price;
  int qty;

  OrderItemData({
    this.productName,
    this.price = 0,
    this.qty = 1,
  });
}

enum DeliveryZoneType {
  insideDhaka('Inside Dhaka', 70),
  outsideDhaka('Outside Dhaka', 130),
  free('Free', 0);

  final String title;
  final int fee;
  const DeliveryZoneType(this.title, this.fee);
}

class CreateOrderDialog extends StatefulWidget {
  final ChatViewModel viewModel;

  const CreateOrderDialog({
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
          child: CreateOrderDialog(viewModel: viewModel),
        );
      },
    );
  }

  @override
  State<CreateOrderDialog> createState() => _CreateOrderDialogState();
}

class _CreateOrderDialogState extends State<CreateOrderDialog> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _discountController;
  late TextEditingController _noteController;

  final List<Map<String, dynamic>> _availableProducts = const [
    {'name': 'Premium A4 Paper Ream (500 Sheets)', 'price': 480},
    {'name': 'Legal Size Document Paper (500 Sheets)', 'price': 580},
    {'name': 'Office Stationery Master Bundle Box', 'price': 1250},
    {'name': 'Express Same-Day Print Pack', 'price': 350},
    {'name': 'Heavy Duty Spiral Bound Notebooks (Pack of 5)', 'price': 650},
  ];

  final List<OrderItemData> _items = [];
  DeliveryZoneType _selectedZone = DeliveryZoneType.insideDhaka;

  @override
  void initState() {
    super.initState();
    final profile = widget.viewModel.customerProfile;
    _nameController = TextEditingController(text: profile.name);
    _phoneController = TextEditingController(text: profile.customerId);
    _addressController = TextEditingController(text: profile.location);
    _discountController = TextEditingController(text: '0');
    _noteController = TextEditingController();

    // Start with 1 empty product row
    _items.add(OrderItemData(productName: null, price: 0, qty: 1));

    _discountController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _discountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  int get _subtotal {
    return _items.fold(0, (sum, item) => sum + (item.price * item.qty));
  }

  int get _discount {
    return int.tryParse(_discountController.text.trim()) ?? 0;
  }

  int get _grandTotal {
    final total = _subtotal + _selectedZone.fee - _discount;
    return total < 0 ? 0 : total;
  }

  bool get _isConfirmEnabled {
    return _items.any((item) => item.productName != null && item.qty > 0);
  }

  void _onConfirmOrder() {
    if (!_isConfirmEnabled) return;

    final selectedProductsSummary = _items
        .where((i) => i.productName != null)
        .map((i) => '${i.productName} (x${i.qty})')
        .join(', ');

    final confirmationMsg =
        '📦 Order Created!\n'
        '• Items: $selectedProductsSummary\n'
        '• Customer: ${_nameController.text.trim()} (${_phoneController.text.trim()})\n'
        '• Delivery: ${_selectedZone.title} (৳${_selectedZone.fee})\n'
        '• Address: ${_addressController.text.trim()}\n'
        '• Grand Total: ৳$_grandTotal';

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
            // 1. Header (Green shopping bag icon + Title, NO CROSS ICON)
            _buildHeader(),

            const Divider(color: Color(0xFF1A2838), height: 1),

            // 2. Scrollable Content Body
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // A. Products Section
                    _buildSectionHeader('PRODUCTS'),
                    UIHelper.verticalSpace(8.h),
                    ..._items.asMap().entries.map((entry) {
                      return _buildProductItemRow(entry.key, entry.value);
                    }),
                    UIHelper.verticalSpace(8.h),
                    _buildAddAnotherItemButton(),

                    UIHelper.verticalSpace(16.h),

                    // B. Customer Details Section (Single line with ellipsis, vertically centered)
                    _buildSectionHeader('CUSTOMER DETAILS'),
                    UIHelper.verticalSpace(8.h),
                    _CustomerDetailField(controller: _nameController, hint: 'Customer Name'),
                    UIHelper.verticalSpace(8.h),
                    _CustomerDetailField(controller: _phoneController, hint: 'Phone / ID', keyboardType: TextInputType.phone),
                    UIHelper.verticalSpace(8.h),
                    _CustomerDetailField(controller: _addressController, hint: 'Delivery Address'),

                    UIHelper.verticalSpace(16.h),

                    // C. Delivery Zone Section
                    _buildSectionHeader('DELIVERY ZONE'),
                    UIHelper.verticalSpace(8.h),
                    _buildDeliveryZoneSelector(),

                    UIHelper.verticalSpace(14.h),

                    // D. Discount & Internal Notes Row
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
                              _buildTextField(_noteController, 'Optional note', null),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(16.h),

                    // E. Calculation Summary Box
                    _buildSummaryCard(),

                    UIHelper.verticalSpace(16.h),

                    // F. Confirm & Create Order Button
                    _buildConfirmButton(),

                    UIHelper.verticalSpace(6.h),

                    // G. Cancel Text Button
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
            Icons.shopping_bag_outlined,
            color: const Color(0xFF00E676),
            size: 20.sp,
          ),
          UIHelper.horizontalSpace(8.w),
          Expanded(
            child: Text(
              'Create Order',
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

  Widget _buildProductItemRow(int index, OrderItemData item) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color(0xFF101924),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: item.productName != null
              ? const Color(0xFF0075FF).withValues(alpha: 0.7)
              : const Color(0xFF1B293A),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Product Dropdown
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              color: const Color(0xFF091019),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0xFF1F3145), width: 1.r),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: item.productName,
                hint: Text(
                  'Select product...',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                ),
                dropdownColor: const Color(0xFF0C1624),
                isExpanded: true,
                icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white.withValues(alpha: 0.7), size: 18.sp),
                items: _availableProducts.map((p) {
                  return DropdownMenuItem<String>(
                    value: p['name'] as String,
                    child: Text(
                      '${p['name']} (৳${p['price']})',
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
                  final match = _availableProducts.firstWhere((p) => p['name'] == val);
                  setState(() {
                    item.productName = val;
                    item.price = match['price'] as int;
                  });
                },
              ),
            ),
          ),

          UIHelper.verticalSpace(8.h),

          // 2. Qty & Subtotal Row
          Row(
            children: [
              // Qty Stepper
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSubHeader('Qty'),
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
                          onPressed: item.qty > 1
                              ? () {
                                  setState(() {
                                    item.qty--;
                                  });
                                }
                              : null,
                        ),
                        Container(
                          width: 28.w,
                          alignment: Alignment.center,
                          child: Text(
                            '${item.qty}',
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
                              item.qty++;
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
                    '৳${item.price * item.qty}',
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

              // Delete button if more than 1 item
              if (_items.length > 1)
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded, color: const Color(0xFFFF5252), size: 18.sp),
                  onPressed: () {
                    setState(() {
                      _items.removeAt(index);
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddAnotherItemButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _items.add(OrderItemData(productName: null, price: 0, qty: 1));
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
              'Add another item',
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

  Widget _buildDeliveryZoneSelector() {
    return Row(
      children: DeliveryZoneType.values.map((zone) {
        final isSelected = _selectedZone == zone;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedZone = zone;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Container(
              margin: EdgeInsets.only(right: zone == DeliveryZoneType.free ? 0 : 8.w),
              padding: EdgeInsets.symmetric(vertical: 9.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF0B253D) : const Color(0xFF101924),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isSelected ? const Color(0xFF0075FF) : const Color(0xFF1B293A),
                  width: 1.2.r,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    zone.title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? const Color(0xFF00A3FF) : Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  UIHelper.verticalSpace(2.h),
                  Text(
                    '৳${zone.fee}',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? const Color(0xFF00A3FF) : Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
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
          _buildSummaryRow('Subtotal', '৳$_subtotal', false),
          UIHelper.verticalSpace(6.h),
          _buildSummaryRow('Delivery', '৳${_selectedZone.fee}', false),
          if (_discount > 0) ...[
            UIHelper.verticalSpace(6.h),
            _buildSummaryRow('Discount', '-৳$_discount', false, color: const Color(0xFFFF5252)),
          ],
          UIHelper.verticalSpace(8.h),
          const Divider(color: Color(0xFF1B293A), height: 1),
          UIHelper.verticalSpace(8.h),
          _buildSummaryRow('Grand Total', '৳$_grandTotal', true, color: const Color(0xFF00E5FF)),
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
      onTap: _isConfirmEnabled ? _onConfirmOrder : null,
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
              Icons.shopping_bag_outlined,
              color: _isConfirmEnabled ? Colors.white : Colors.white.withValues(alpha: 0.3),
              size: 16.sp,
            ),
            UIHelper.horizontalSpace(6.w),
            Flexible(
              child: Text(
                'Confirm & Create Order',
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
