import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/gen/assets.gen.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/courier_models.dart';

class CourierConfigModal extends StatefulWidget {
  final CourierProvider provider;
  final Function(String key1, String key2) onSave;

  const CourierConfigModal({
    super.key,
    required this.provider,
    required this.onSave,
  });

  static Future<void> show(
    BuildContext context, {
    required CourierProvider provider,
    required Function(String key1, String key2) onSave,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CourierConfigModal(provider: provider, onSave: onSave),
    );
  }

  @override
  State<CourierConfigModal> createState() => _CourierConfigModalState();
}

class _CourierConfigModalState extends State<CourierConfigModal> {
  final _key1Controller = TextEditingController();
  final _key2Controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.provider == CourierProvider.redx) {
      _key1Controller.text = 'redx_live_sec_89234190';
    }
  }

  @override
  void dispose() {
    _key1Controller.dispose();
    _key2Controller.dispose();
    super.dispose();
  }

  String _getTitle() {
    switch (widget.provider) {
      case CourierProvider.steadfast:
        return 'Configure Steadfast Merchant API';
      case CourierProvider.pathao:
        return 'Configure Pathao Courier OAuth2';
      case CourierProvider.redx:
        return 'Configure RedX Bearer Token';
    }
  }

  String _getLabel1() {
    switch (widget.provider) {
      case CourierProvider.steadfast:
        return 'API Key';
      case CourierProvider.pathao:
        return 'Client ID / App Key';
      case CourierProvider.redx:
        return 'Official Bearer API Token';
    }
  }

  String _getLabel2() {
    switch (widget.provider) {
      case CourierProvider.steadfast:
        return 'Secret Key';
      case CourierProvider.pathao:
        return 'Client Secret';
      case CourierProvider.redx:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasSecondField = widget.provider != CourierProvider.redx;

    return Container(
      padding: EdgeInsets.fromLTRB(
        20.w,
        14.h,
        20.w,
        MediaQuery.of(context).viewInsets.bottom + 28.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF07121F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(color: const Color(0xFF14273E), width: 0.8),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Row(
              children: [
                _buildModalCourierIcon(widget.provider),
                UIHelper.horizontalSpace(10.w),
                Expanded(
                  child: Text(
                    _getTitle(),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              'Enter your courier merchant credentials for automated order dispatch and tracking.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
            UIHelper.verticalSpace(16.h),

            // Field 1
            Text(
              _getLabel1(),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            _buildTextField(_key1Controller, 'Enter ${_getLabel1()}'),

            if (hasSecondField) ...[
              UIHelper.verticalSpace(14.h),
              Text(
                _getLabel2(),
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
              ),
              UIHelper.verticalSpace(6.h),
              _buildTextField(
                _key2Controller,
                'Enter ${_getLabel2()}',
                isObscure: true,
              ),
            ],

            UIHelper.verticalSpace(22.h),

            AccountGradientButton(
              text: 'Save & Authenticate Courier',
              icon: Icons.check_circle_outline_rounded,
              onTap: () {
                widget.onSave(_key1Controller.text, _key2Controller.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint, {
    bool isObscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isObscure,
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 12.5.sp,
        color: Colors.white,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.sp,
          color: Colors.white30,
        ),
        filled: true,
        fillColor: const Color(0xFF03070E),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xFF162D46)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xFF162D46)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xFF00C7F2)),
        ),
      ),
    );
  }

  Widget _buildModalCourierIcon(CourierProvider provider) {
    switch (provider) {
      case CourierProvider.steadfast:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.srteadfast.image(
            width: 26.r,
            height: 26.r,
            fit: BoxFit.contain,
          ),
        );
      case CourierProvider.pathao:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.pathaoCourier.image(
            width: 26.r,
            height: 26.r,
            fit: BoxFit.contain,
          ),
        );
      case CourierProvider.redx:
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Assets.images.redx.image(
            width: 28.r,
            height: 28.r,
            fit: BoxFit.contain,
          ),
        );
    }
  }
}
