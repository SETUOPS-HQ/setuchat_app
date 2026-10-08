import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/customer_model.dart';
import '../../view_models/customers_view_model.dart';

class AddCustomerDialog extends StatefulWidget {
  final CustomersViewModel viewModel;
  final CustomerModel? existingCustomer;

  const AddCustomerDialog({
    super.key,
    required this.viewModel,
    this.existingCustomer,
  });

  static Future<void> show(
    BuildContext context,
    CustomersViewModel viewModel, {
    CustomerModel? existingCustomer,
  }) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.70),
      builder: (ctx) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AddCustomerDialog(
            viewModel: viewModel,
            existingCustomer: existingCustomer,
          ),
        );
      },
    );
  }

  @override
  State<AddCustomerDialog> createState() => _AddCustomerDialogState();
}

class _AddCustomerDialogState extends State<AddCustomerDialog> {
  late TextEditingController _nameController;
  late TextEditingController _idController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _tagsController;
  late TextEditingController _notesController;

  CustomerChannel _selectedChannel = CustomerChannel.facebook;
  VipTier _selectedVipTier = VipTier.standard;

  @override
  void initState() {
    super.initState();
    final c = widget.existingCustomer;
    _nameController = TextEditingController(text: c?.name ?? '');
    _idController = TextEditingController(
      text: c?.identifier ??
          (c == null
              ? '39124231470${DateTime.now().millisecond}'
              : c.identifier),
    );
    _phoneController = TextEditingController(text: c?.phone ?? '');
    _emailController = TextEditingController(text: c?.email ?? '');
    _tagsController = TextEditingController(text: c?.tags.join(', ') ?? '');
    _notesController = TextEditingController(text: c?.notes ?? '');

    if (c != null) {
      _selectedChannel = c.channel;
      _selectedVipTier = c.vipTier;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _tagsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _onSave() {
    final name = _nameController.text.trim();
    final identifier = _idController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF381216),
          content: Text(
            'Please enter customer name',
            style: TextStyle(fontFamily: 'Poppins', fontSize: 12.sp),
          ),
        ),
      );
      return;
    }

    final tags = _tagsController.text
        .split(',')
        .map((t) => t.trim().replaceAll('#', ''))
        .where((t) => t.isNotEmpty)
        .toList();

    if (widget.existingCustomer != null) {
      final updated = widget.existingCustomer!.copyWith(
        name: name,
        identifier: identifier.isEmpty
            ? widget.existingCustomer!.identifier
            : identifier,
        channel: _selectedChannel,
        vipTier: _selectedVipTier,
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        tags: tags,
        notes: _notesController.text.trim(),
      );
      widget.viewModel.updateCustomer(updated);
    } else {
      final newCustomer = CustomerModel(
        id: 'cust_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        identifier: identifier.isEmpty
            ? 'UID_${DateTime.now().millisecond}'
            : identifier,
        channel: _selectedChannel,
        vipTier: _selectedVipTier,
        conversationCount: 1,
        lastActive: 'Just now',
        tags: tags.isEmpty ? const ['new_contact'] : tags,
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        notes: _notesController.text.trim(),
        createdAt: DateTime.now(),
      );
      widget.viewModel.addCustomer(newCustomer);
    }

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0A2E22),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFF00E5A3).withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded,
                color: const Color(0xFF00E5A3), size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                widget.existingCustomer != null
                    ? 'Customer profile updated successfully.'
                    : 'Customer "$name" added to directory.',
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
    final isEditing = widget.existingCustomer != null;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.75.sh,
          maxWidth: 380.w,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0C141F),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: const Color(0xFF1B2D42),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.65),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 12.h, 10.w, 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      isEditing ? 'Edit Customer' : 'Add New Customer',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white54,
                      size: 20.sp,
                    ),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),

            const Divider(color: Color(0xFF162537), height: 1),

            // Scrollable Form
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Customer Name *'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _nameController,
                      hint: 'e.g. Faiaz Hasan',
                    ),

                    UIHelper.verticalSpace(10.h),

                    _buildLabel('Contact ID / Phone / UID'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _idController,
                      hint: 'e.g. 39124231470523686',
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Channel & VIP Tier Row
                    Row(
                      children: [
                        // Channel
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Channel'),
                              UIHelper.verticalSpace(4.h),
                              Container(
                                height: 38.h,
                                padding:
                                    EdgeInsets.symmetric(horizontal: 10.w),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF08121E),
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: const Color(0xFF192C40),
                                    width: 1.r,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<CustomerChannel>(
                                    value: _selectedChannel,
                                    isExpanded: true,
                                    dropdownColor: const Color(0xFF0D1826),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Colors.white70,
                                      size: 18.sp,
                                    ),
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.sp,
                                      color: Colors.white,
                                    ),
                                    items: CustomerChannel.values.map((ch) {
                                      return DropdownMenuItem(
                                        value: ch,
                                        child: Text(ch.label),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _selectedChannel = val);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        UIHelper.horizontalSpace(10.w),

                        // VIP Tier
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('VIP Tier'),
                              UIHelper.verticalSpace(4.h),
                              Container(
                                height: 38.h,
                                padding:
                                    EdgeInsets.symmetric(horizontal: 10.w),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF08121E),
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: const Color(0xFF192C40),
                                    width: 1.r,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<VipTier>(
                                    value: _selectedVipTier,
                                    isExpanded: true,
                                    dropdownColor: const Color(0xFF0D1826),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Colors.white70,
                                      size: 18.sp,
                                    ),
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.sp,
                                      color: Colors.white,
                                    ),
                                    items: VipTier.values.map((tier) {
                                      return DropdownMenuItem(
                                        value: tier,
                                        child: Text(tier.label),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _selectedVipTier = val);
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

                    UIHelper.verticalSpace(10.h),

                    // Phone & Email Row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Phone Number'),
                              UIHelper.verticalSpace(4.h),
                              _buildTextInput(
                                controller: _phoneController,
                                hint: '01521759545',
                                keyboardType: TextInputType.phone,
                              ),
                            ],
                          ),
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Email Address'),
                              UIHelper.verticalSpace(4.h),
                              _buildTextInput(
                                controller: _emailController,
                                hint: 'user@email.com',
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(10.h),

                    _buildLabel('Segment Tags (comma separated)'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _tagsController,
                      hint: 'e.g. service_inquiry, product_availability',
                    ),

                    UIHelper.verticalSpace(10.h),

                    _buildLabel('CRM Notes'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _notesController,
                      hint: 'Add interaction notes or client preferences...',
                      minLines: 2,
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
            ),

            const Divider(color: Color(0xFF162537), height: 1),

            // Footer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(8.r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFF1C3147),
                              width: 1.r,
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _onSave,
                        borderRadius: BorderRadius.circular(8.r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0091FF),
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0091FF)
                                    .withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 15.sp,
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Text(
                                isEditing ? 'Save Changes' : 'Save Customer',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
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

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 11.sp,
        fontWeight: FontWeight.w500,
        color: Colors.white.withValues(alpha: 0.85),
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    int minLines = 1,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 11.w, vertical: minLines > 1 ? 8.h : 0),
      alignment: minLines > 1 ? Alignment.topLeft : Alignment.centerLeft,
      height: minLines > 1 ? null : 38.h,
      decoration: BoxDecoration(
        color: const Color(0xFF08121E),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFF192C40),
          width: 1.r,
        ),
      ),
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.sp,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            color: Colors.white.withValues(alpha: 0.30),
          ),
        ),
      ),
    );
  }
}
