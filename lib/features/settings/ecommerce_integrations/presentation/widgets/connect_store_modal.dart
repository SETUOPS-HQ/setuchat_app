import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/features/settings/account_settings/presentation/widgets/account_gradient_button.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/ecommerce_models.dart';

class ConnectStoreModal extends StatefulWidget {
  final EcommercePlatform platform;
  final Function({required String name, required String url}) onConnect;

  const ConnectStoreModal({
    super.key,
    required this.platform,
    required this.onConnect,
  });

  static Future<void> show(
    BuildContext context, {
    required EcommercePlatform platform,
    required Function({required String name, required String url}) onConnect,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ConnectStoreModal(platform: platform, onConnect: onConnect),
    );
  }

  @override
  State<ConnectStoreModal> createState() => _ConnectStoreModalState();
}

class _ConnectStoreModalState extends State<ConnectStoreModal> {
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _keyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    switch (widget.platform) {
      case EcommercePlatform.shopify:
        _nameController.text = 'My Shopify Store';
        _urlController.text = 'mystore.myshopify.com';
        break;
      case EcommercePlatform.woocommerce:
        _nameController.text = 'My WooCommerce Shop';
        _urlController.text = 'https://mystore.com';
        break;
      case EcommercePlatform.daraz:
        _nameController.text = 'Daraz Official Store';
        _urlController.text = 'daraz.com.bd/shop/official';
        break;
      case EcommercePlatform.customApi:
        _nameController.text = 'In-House Warehouse ERP';
        _urlController.text = 'https://api.internal.com/catalog';
        break;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  String _getTitle() {
    switch (widget.platform) {
      case EcommercePlatform.shopify:
        return 'Connect Shopify Store';
      case EcommercePlatform.woocommerce:
        return 'Connect WooCommerce Store';
      case EcommercePlatform.daraz:
        return 'Connect Daraz BD Seller Center';
      case EcommercePlatform.customApi:
        return 'Connect Custom ERP / Webhook';
    }
  }

  String _getKeyLabel() {
    switch (widget.platform) {
      case EcommercePlatform.shopify:
        return 'Admin API Access Token';
      case EcommercePlatform.woocommerce:
        return 'REST API Consumer Key';
      case EcommercePlatform.daraz:
        return 'Daraz Open Platform App Key';
      case EcommercePlatform.customApi:
        return 'API Bearer Token / Webhook Secret';
    }
  }

  @override
  Widget build(BuildContext context) {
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
            Text(
              _getTitle(),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              'Enter your store credentials to import catalog and synchronize stock levels.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
            UIHelper.verticalSpace(16.h),

            // Store Name
            Text(
              'Store Display Name',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            _buildTextField(_nameController, 'e.g. Flagship Store'),

            UIHelper.verticalSpace(12.h),

            // Store URL / Domain
            Text(
              'Store URL / Domain',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            _buildTextField(_urlController, 'https://...'),

            UIHelper.verticalSpace(12.h),

            // API Token / Key
            Text(
              _getKeyLabel(),
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            _buildTextField(
              _keyController,
              'Paste credentials here',
              isObscure: true,
            ),

            UIHelper.verticalSpace(22.h),

            AccountGradientButton(
              text: 'Connect & Sync Catalog',
              icon: Icons.sync_rounded,
              onTap: () {
                final name = _nameController.text.trim().isEmpty
                    ? 'Connected Store'
                    : _nameController.text.trim();
                final url = _urlController.text.trim().isEmpty
                    ? 'store.online'
                    : _urlController.text.trim();

                widget.onConnect(name: name, url: url);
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
        fontFamily: 'Poppins',
        fontSize: 13.sp,
        color: Colors.white,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12.5.sp,
          color: Colors.white30,
        ),
        filled: true,
        fillColor: const Color(0xFF03070E),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14.w,
          vertical: 11.h,
        ),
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
}
