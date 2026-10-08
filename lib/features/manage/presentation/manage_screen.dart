import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../models/manage_topic_item.dart';
import '../view_models/manage_view_model.dart';
import '../customers/presentation/customers_screen.dart';
import '../orders/presentation/orders_screen.dart';
import '../products/presentation/products_screen.dart';
import '../saved_replies/presentation/saved_replies_screen.dart';
import 'widgets/business_summary_card.dart';
import 'widgets/manage_header.dart';
import 'widgets/manage_topic_card.dart';

class ManageScreen extends StatelessWidget {
  const ManageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ManageViewModel>(
      create: (_) => locator.isRegistered<ManageViewModel>()
          ? locator<ManageViewModel>()
          : ManageViewModel(),
      child: const _ManageViewContent(),
    );
  }
}

class _ManageViewContent extends StatelessWidget {
  const _ManageViewContent();

  void _onTopicTapped(BuildContext context, ManageTopicItem topic) {
    context.read<ManageViewModel>().selectTopic(topic.id);

    if (topic.id == 'orders') {
      Navigator.of(context).push(
        SmoothSlidePageRoute(
          child: const OrdersScreen(),
          settings: const RouteSettings(name: Routes.ordersScreen),
        ),
      );
      return;
    }

    if (topic.id == 'products') {
      Navigator.of(context).push(
        SmoothSlidePageRoute(
          child: const ProductsScreen(),
          settings: const RouteSettings(name: Routes.productsScreen),
        ),
      );
      return;
    }

    if (topic.id == 'customers') {
      Navigator.of(context).push(
        SmoothSlidePageRoute(
          child: const CustomersScreen(),
          settings: const RouteSettings(name: Routes.customersScreen),
        ),
      );
      return;
    }

    if (topic.id == 'saved_replies') {
      Navigator.of(context).push(
        SmoothSlidePageRoute(
          child: const SavedRepliesScreen(),
          settings: const RouteSettings(name: Routes.savedRepliesScreen),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C243B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: topic.accentColor.withValues(alpha: 0.5),
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(topic.icon, color: topic.accentColor, size: 18.sp),
            UIHelper.horizontalSpace(10.w),
            Expanded(
              child: Text(
                '${topic.title} module selected. Details coming next.',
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
    final viewModel = context.watch<ManageViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Centered Header
            const ManageHeader(),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 100.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Business Overview Hero Summary Card
                    BusinessSummaryCard(viewModel: viewModel),

                    UIHelper.verticalSpace(20.h),

                    // Section Title
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Business Tools',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        // Container(
                        //   padding: EdgeInsets.symmetric(
                        //     horizontal: 8.w,
                        //     vertical: 3.h,
                        //   ),
                        //   decoration: BoxDecoration(
                        //     color: const Color(0xFF0F263C),
                        //     borderRadius: BorderRadius.circular(6.r),
                        //     border: Border.all(
                        //       color: const Color(0xFF1E466E),
                        //       width: 0.8.r,
                        //     ),
                        //   ),
                        //   child: Text(
                        //     '${viewModel.topics.length} Sections',
                        //     style: TextStyle(
                        //       fontFamily: 'Poppins',
                        //       fontSize: 11.sp,
                        //       fontWeight: FontWeight.w500,
                        //       color: Colors.white.withValues(alpha: 0.7),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),

                    UIHelper.verticalSpace(12.h),

                    // The 4 Main Topic Cards (Orders, Products, Customers, Save replies)
                    ...viewModel.topics.map(
                      (topic) => ManageTopicCard(
                        topic: topic,
                        onTap: () => _onTopicTapped(context, topic),
                      ),
                    ),

                    UIHelper.verticalSpace(16.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
