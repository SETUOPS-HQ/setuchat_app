import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../models/product_model.dart';
import '../../view_models/products_view_model.dart';

class AddProductDialog extends StatefulWidget {
  final ProductsViewModel viewModel;

  const AddProductDialog({
    super.key,
    required this.viewModel,
  });

  static Future<void> show(BuildContext context, ProductsViewModel viewModel) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.70),
      builder: (ctx) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AddProductDialog(viewModel: viewModel),
        );
      },
    );
  }

  @override
  State<AddProductDialog> createState() => _AddProductDialogState();
}

class _AddProductDialogState extends State<AddProductDialog> {
  late TextEditingController _titleController;
  late TextEditingController _skuController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _urlController;
  late TextEditingController _imageUrlController;
  late TextEditingController _locationController;
  late TextEditingController _quantityController;

  String _selectedCategory = 'Select category';
  String _selectedCurrency = 'BDT (৳)';
  final List<String> _images = [];
  final List<Map<String, dynamic>> _stockLocations = [];
  int _initialStock = 0;

  final List<String> _categoryOptions = const [
    'Select category',
    'Consulting & Advisory',
    'Apparel & Fashion',
    'Digital Services',
    'Physical Goods',
    'Electronics',
    'Home & Living',
  ];

  final List<String> _currencyOptions = const [
    'BDT (৳)',
    'USD (\$)',
    'EUR (€)',
    'GBP (£)',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _skuController = TextEditingController(text: 'CLO-A1B2');
    _descriptionController = TextEditingController();
    _priceController = TextEditingController(text: '0');
    _urlController = TextEditingController();
    _imageUrlController = TextEditingController();
    _locationController = TextEditingController();
    _quantityController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _skuController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _urlController.dispose();
    _imageUrlController.dispose();
    _locationController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _generateAutoSku() {
    final randomSuffix = (1000 + DateTime.now().millisecond % 9000).toString();
    setState(() {
      _skuController.text = 'PRD-$randomSuffix';
    });
  }

  void _addImageUrl() {
    final url = _imageUrlController.text.trim();
    if (url.isNotEmpty && !_images.contains(url)) {
      setState(() {
        _images.add(url);
        _imageUrlController.clear();
      });
    }
  }

  void _uploadFromDevice() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFF0091FF).withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded,
                color: const Color(0xFF0091FF), size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                'Image selected from device successfully.',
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
    setState(() {
      _images.add('device_image_${DateTime.now().millisecondsSinceEpoch}.jpg');
    });
  }

  int get _totalStockUnits {
    int locTotal = _stockLocations.fold<int>(
      0,
      (sum, item) => sum + (item['quantity'] as int? ?? 0),
    );
    return locTotal + _initialStock;
  }

  void _addStockLocation() {
    final loc = _locationController.text.trim();
    final qty = int.tryParse(_quantityController.text.trim()) ?? 0;
    if (qty > 0) {
      setState(() {
        _stockLocations.add({
          'location': loc.isEmpty ? 'Main Stock' : loc,
          'quantity': qty,
        });
        _locationController.clear();
        _quantityController.clear();
      });
    } else {
      // If only quantity entered or just default
      final defaultQty = int.tryParse(_quantityController.text.trim()) ?? 1;
      setState(() {
        _initialStock += defaultQty;
        _quantityController.clear();
        _locationController.clear();
      });
    }
  }

  void _onSave() {
    final title = _titleController.text.trim();
    final sku = _skuController.text.trim();
    final price = double.tryParse(_priceController.text.trim()) ?? 0.0;

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF381216),
          content: Text(
            'Please enter a product title',
            style: TextStyle(fontFamily: 'Poppins', fontSize: 12.sp),
          ),
        ),
      );
      return;
    }

    final totalStock = _totalStockUnits;
    ProductStockStatus stockStatus = ProductStockStatus.inStock;
    if (totalStock == 0) {
      stockStatus = ProductStockStatus.outOfStock;
    } else if (totalStock <= 5) {
      stockStatus = ProductStockStatus.lowStock;
    }

    final newProduct = ProductModel(
      id: 'prod_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      sku: sku.isEmpty ? 'SKU-GEN' : sku,
      category: _selectedCategory == 'Select category'
          ? 'Physical Goods'
          : _selectedCategory,
      price: price,
      currency: _selectedCurrency,
      stockCount: totalStock,
      stockStatus: stockStatus,
      publishStatus: ProductPublishStatus.active,
      description: _descriptionController.text.trim(),
      productUrl: _urlController.text.trim(),
      images: List.from(_images),
      stockLocations: List.from(_stockLocations),
      createdAt: DateTime.now(),
    );

    widget.viewModel.addProduct(newProduct);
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
                'Product "$title" added to catalog successfully.',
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
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.68.sh,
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
            // 1. Fixed Header
            _buildHeader(context),

            const Divider(color: Color(0xFF162537), height: 1),

            // 2. Scrollable Body
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Field 1: Product Title *
                    _buildLabel('Product Title *'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _titleController,
                      hint: 'e.g. Premium Cotton Shirt',
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Field 2: SKU * & Category Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // SKU *
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('SKU *'),
                              UIHelper.verticalSpace(4.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextInput(
                                      controller: _skuController,
                                      hint: 'CLO-A1B2',
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(6.w),
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: _generateAutoSku,
                                      borderRadius: BorderRadius.circular(8.r),
                                      child: Container(
                                        height: 38.h,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 9.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF101F2F),
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                          border: Border.all(
                                            color: const Color(0xFF1F3A56),
                                            width: 1.r,
                                          ),
                                        ),
                                        child: Text(
                                          'Auto',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 11.5.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white
                                                .withValues(alpha: 0.85),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        UIHelper.horizontalSpace(10.w),

                        // Category
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Category'),
                              UIHelper.verticalSpace(4.h),
                              _buildCategoryDropdown(),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Field 3: Description
                    _buildLabel('Description'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _descriptionController,
                      hint: 'Brief product description...',
                      minLines: 2,
                      maxLines: 3,
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Field 4: Price * & Currency Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Price *
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Price *'),
                              UIHelper.verticalSpace(4.h),
                              _buildPriceInput(),
                            ],
                          ),
                        ),

                        UIHelper.horizontalSpace(10.w),

                        // Currency
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Currency'),
                              UIHelper.verticalSpace(4.h),
                              _buildCurrencyDropdown(),
                            ],
                          ),
                        ),
                      ],
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Field 5: Product URL
                    _buildLabel('Product URL'),
                    UIHelper.verticalSpace(4.h),
                    _buildTextInput(
                      controller: _urlController,
                      hint: 'https://yourstore.com/product-page',
                      keyboardType: TextInputType.url,
                    ),

                    UIHelper.verticalSpace(10.h),

                    // Field 6: Product Images & URLs + Upload from Device
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: _buildLabel('Product Images & URLs'),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        GestureDetector(
                          onTap: _uploadFromDevice,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.file_upload_outlined,
                                color: const Color(0xFF0091FF),
                                size: 14.sp,
                              ),
                              UIHelper.horizontalSpace(4.w),
                              Text(
                                'Upload from Device',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.5.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF0091FF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(6.h),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextInput(
                            controller: _imageUrlController,
                            hint:
                                'Or paste image URL (https://example.com/image.jpg)',
                            keyboardType: TextInputType.url,
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _addImageUrl,
                            borderRadius: BorderRadius.circular(8.r),
                            child: Container(
                              height: 42.h,
                              width: 42.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color(0xFF101F2F),
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: const Color(0xFF1F3A56),
                                  width: 1.r,
                                ),
                              ),
                              child: Icon(
                                Icons.add_rounded,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (_images.isNotEmpty) ...[
                      UIHelper.verticalSpace(8.h),
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 6.h,
                        children: _images.map((img) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0A1E30),
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: const Color(0xFF163E63),
                                width: 0.8.r,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.image_outlined,
                                  color: const Color(0xFF00B4FF),
                                  size: 13.sp,
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Flexible(
                                  child: Text(
                                    img.length > 20
                                        ? '${img.substring(0, 18)}...'
                                        : img,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(6.w),
                                GestureDetector(
                                  onTap: () {
                                    setState(() => _images.remove(img));
                                  },
                                  child: Icon(
                                    Icons.close_rounded,
                                    color: Colors.white54,
                                    size: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],

                    UIHelper.verticalSpace(16.h),

                    // Field 7: Inventory & Stock Box Card
                    _buildInventoryStockCard(),
                  ],
                ),
              ),
            ),

            const Divider(color: Color(0xFF162537), height: 1),

            // 3. Fixed Footer Actions: Cancel & Add Product
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 12.h, 10.w, 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              'Add New Product',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.5.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.close_rounded,
              color: Colors.white.withValues(alpha: 0.55),
              size: 20.sp,
            ),
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 11.5.sp,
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
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: minLines > 1 ? 8.h : 0),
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

  Widget _buildPriceInput() {
    return Container(
      height: 38.h,
      padding: EdgeInsets.symmetric(horizontal: 11.w),
      decoration: BoxDecoration(
        color: const Color(0xFF08121E),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFF192C40),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          Text(
            '৳',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.65),
            ),
          ),
          UIHelper.horizontalSpace(8.w),
          Expanded(
            child: TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5.sp,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: '0',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Container(
      height: 38.h,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: const Color(0xFF08121E),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFF192C40),
          width: 1.r,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          isExpanded: true,
          dropdownColor: const Color(0xFF0D1826),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white.withValues(alpha: 0.7),
            size: 18.sp,
          ),
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            color: Colors.white,
          ),
          items: _categoryOptions.map((c) {
            return DropdownMenuItem<String>(
              value: c,
              child: Text(
                c,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  color: c == 'Select category'
                      ? Colors.white.withValues(alpha: 0.45)
                      : Colors.white,
                ),
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() => _selectedCategory = val);
            }
          },
        ),
      ),
    );
  }

  Widget _buildCurrencyDropdown() {
    return Container(
      height: 38.h,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: const Color(0xFF08121E),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFF192C40),
          width: 1.r,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCurrency,
          isExpanded: true,
          dropdownColor: const Color(0xFF0D1826),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white.withValues(alpha: 0.7),
            size: 18.sp,
          ),
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.sp,
            color: Colors.white,
          ),
          items: _currencyOptions.map((c) {
            return DropdownMenuItem<String>(
              value: c,
              child: Text(
                c,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.sp,
                  color: Colors.white,
                ),
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() => _selectedCurrency = val);
            }
          },
        ),
      ),
    );
  }

  Widget _buildInventoryStockCard() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFF08121D),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFF162B40),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Inventory & Stock + Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Inventory & Stock',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    UIHelper.verticalSpace(2.h),
                    Text(
                      'Total available stock across your business.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.5.sp,
                        color: Colors.white.withValues(alpha: 0.50),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF092033),
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: const Color(0xFF10436C),
                    width: 0.8.r,
                  ),
                ),
                child: Text(
                  'Total: $_totalStockUnits units',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF00B4FF),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          // Subheader: Initial Stock Quantity
          Text(
            'Initial Stock Quantity',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.70),
            ),
          ),

          UIHelper.verticalSpace(4.h),

          // Row: Location input + Quantity input + Add button
          Row(
            children: [
              Expanded(
                flex: 5,
                child: _buildTextInput(
                  controller: _locationController,
                  hint: 'Location (default: Main Stock)',
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                flex: 3,
                child: _buildTextInput(
                  controller: _quantityController,
                  hint: 'Quantity',
                  keyboardType: TextInputType.number,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _addStockLocation,
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    height: 38.h,
                    padding: EdgeInsets.symmetric(horizontal: 11.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF101F2F),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFF1F3A56),
                        width: 1.r,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 15.sp,
                        ),
                        UIHelper.horizontalSpace(3.w),
                        Text(
                          'Add',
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

          if (_stockLocations.isNotEmpty) ...[
            UIHelper.verticalSpace(8.h),
            Column(
              children: _stockLocations.asMap().entries.map((entry) {
                final item = entry.value;
                return Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '• ${item['location']}: ${item['quantity']} units',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          color: Colors.white70,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() => _stockLocations.removeAt(entry.key));
                        },
                        child: Icon(Icons.close_rounded,
                            size: 14.sp, color: Colors.white38),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],

          UIHelper.verticalSpace(8.h),

          // Tip text
          Text(
            'Tip: Leaving location blank defaults to "Main Stock". Clicking Save will automatically include this quantity.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5.sp,
              color: Colors.white.withValues(alpha: 0.40),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Cancel button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.of(context).pop(),
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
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
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ),
          ),

          UIHelper.horizontalSpace(10.w),

          // Add Product button (Primary Blue with icon)
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _onSave,
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF0091FF),
                  borderRadius: BorderRadius.circular(8.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0091FF).withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.save_outlined,
                      color: Colors.white,
                      size: 16.sp,
                    ),
                    UIHelper.horizontalSpace(6.w),
                    Text(
                      'Add Product',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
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
    );
  }
}
