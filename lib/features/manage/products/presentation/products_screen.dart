import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/products_view_model.dart';
import 'widgets/add_product_dialog.dart';
import 'widgets/product_card.dart';
import 'widgets/products_filter_bar.dart';
import 'widgets/products_header.dart';
import 'widgets/products_metrics_row.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProductsViewModel>(
      create: (_) => locator.isRegistered<ProductsViewModel>()
          ? locator<ProductsViewModel>()
          : ProductsViewModel(),
      child: const _ProductsViewContent(),
    );
  }
}

class _ProductsViewContent extends StatelessWidget {
  const _ProductsViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductsViewModel>();
    final products = viewModel.filteredProducts;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header (Back button, Title, Subtitle, Add Product, Import, Export, Connect Store)
            ProductsHeader(viewModel: viewModel),

            UIHelper.verticalSpace(12.h),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 5 Metrics Cards (Total, In Stock, Low Stock, Out of Stock, Catalog Value)
                    ProductsMetricsRow(viewModel: viewModel),

                    UIHelper.verticalSpace(14.h),

                    // Search, Categories, Sort, View Toggle & Status Chips
                    ProductsFilterBar(viewModel: viewModel),

                    UIHelper.verticalSpace(14.h),

                    // Products List or Grid View
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: products.isEmpty
                          ? _buildEmptyState(context, viewModel)
                          : viewModel.isGridView
                              ? GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 10.w,
                                    mainAxisSpacing: 10.h,
                                    childAspectRatio: 0.68,
                                  ),
                                  itemCount: products.length,
                                  itemBuilder: (context, index) {
                                    final product = products[index];
                                    return ProductCard(
                                      product: product,
                                      isGridView: true,
                                      onToggleStatus: () => viewModel
                                          .togglePublishStatus(product.id),
                                      onDelete: () => viewModel
                                          .deleteProduct(product.id),
                                    );
                                  },
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: products.length,
                                  itemBuilder: (context, index) {
                                    final product = products[index];
                                    return ProductCard(
                                      product: product,
                                      isGridView: false,
                                      onToggleStatus: () => viewModel
                                          .togglePublishStatus(product.id),
                                      onDelete: () => viewModel
                                          .deleteProduct(product.id),
                                    );
                                  },
                                ),
                    ),

                    UIHelper.verticalSpace(30.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, ProductsViewModel viewModel) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: const Color(0xFF091420),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFF172B40), width: 1.r),
      ),
      child: Column(
        children: [
          Container(
            width: 56.r,
            height: 56.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF0F263C),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1E466E), width: 1.r),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              color: const Color(0xFF00B4FF),
              size: 26.sp,
            ),
          ),
          UIHelper.verticalSpace(14.h),
          Text(
            'No products found',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(6.h),
          Text(
            'Try adjusting your search terms or filters to find items in your catalog.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.55),
              height: 1.4,
            ),
          ),
          UIHelper.verticalSpace(16.h),
          ElevatedButton.icon(
            onPressed: () => AddProductDialog.show(context, viewModel),
            icon: Icon(Icons.add_rounded, size: 18.sp),
            label: const Text('Add Product'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0091FF),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
