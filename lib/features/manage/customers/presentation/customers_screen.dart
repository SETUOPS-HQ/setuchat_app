import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/customers_view_model.dart';
import 'customer_profile_screen.dart';
import 'widgets/add_customer_dialog.dart';
import 'widgets/customer_card.dart';
import 'widgets/customer_details_dialog.dart';
import 'widgets/customers_filter_bar.dart';
import 'widgets/customers_header.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CustomersViewModel>(
      create: (_) => locator.isRegistered<CustomersViewModel>()
          ? locator<CustomersViewModel>()
          : CustomersViewModel(),
      child: const _CustomersViewContent(),
    );
  }
}

class _CustomersViewContent extends StatelessWidget {
  const _CustomersViewContent();

  void _confirmDelete(BuildContext context, CustomersViewModel viewModel,
      String customerId, String customerName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F1B28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1E354F), width: 1),
        ),
        title: Text(
          'Delete Customer',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "$customerName" from your directory? This action cannot be undone.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12.5.sp,
            color: Colors.white.withValues(alpha: 0.75),
            height: 1.4,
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
                color: Colors.white54,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              viewModel.deleteCustomer(customerId);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF381216),
                  content: Text(
                    'Customer "$customerName" deleted',
                    style: TextStyle(fontFamily: 'Poppins', fontSize: 12.sp),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5252),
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
    final customers = viewModel.filteredCustomers;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header (Back, Title, Subtitle, Add Customer, Export to Excel)
            CustomersHeader(viewModel: viewModel),

            UIHelper.verticalSpace(12.h),

            // 2. Filter Bar (Search & All Sources PopupMenuButton)
            CustomersFilterBar(viewModel: viewModel),

            UIHelper.verticalSpace(12.h),

            // 3. Customer List
            Expanded(
              child: customers.isEmpty
                  ? _buildEmptyState(context, viewModel)
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                      itemCount: customers.length,
                      itemBuilder: (context, index) {
                        final customer = customers[index];
                        return CustomerCard(
                          customer: customer,
                          onView: () {
                            Navigator.push(
                              context,
                              SmoothSlidePageRoute(
                                child:
                                    CustomerProfileScreen(customer: customer),
                                settings: const RouteSettings(
                                  name: Routes.customerProfileScreen,
                                ),
                              ),
                            );
                          },
                          onEdit: () => AddCustomerDialog.show(
                            context,
                            viewModel,
                            existingCustomer: customer,
                          ),
                          onDelete: () => _confirmDelete(
                            context,
                            viewModel,
                            customer.id,
                            customer.name,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, CustomersViewModel viewModel) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 36.h, horizontal: 20.w),
        decoration: BoxDecoration(
          color: const Color(0xFF091420),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFF172B40), width: 1.r),
        ),
        child: Column(
          children: [
            Container(
              width: 54.r,
              height: 54.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF0F263C),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1E466E), width: 1.r),
              ),
              child: Icon(
                Icons.people_outline_rounded,
                color: const Color(0xFF00B4FF),
                size: 26.sp,
              ),
            ),
            UIHelper.verticalSpace(14.h),
            Text(
              'No customers found',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              'Try searching with another name, phone number or clearing active channel filters.',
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
              onPressed: () => AddCustomerDialog.show(context, viewModel),
              icon: Icon(Icons.person_add_alt_1_rounded, size: 16.sp),
              label: const Text('Add Customer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0091FF),
                foregroundColor: Colors.white,
                padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
