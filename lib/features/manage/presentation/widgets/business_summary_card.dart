import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/manage_view_model.dart';

class BusinessSummaryCard extends StatelessWidget {
  final ManageViewModel viewModel;

  const BusinessSummaryCard({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF07192C),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF103355),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF07192C).withValues(alpha: 0.6),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Store Name + Live Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 34.r,
                      height: 34.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E2E50),
                        borderRadius: BorderRadius.circular(9.r),
                        border: Border.all(
                          color: const Color(0xFF184E82),
                          width: 1.r,
                        ),
                      ),
                      child: Icon(
                        Icons.storefront_rounded,
                        color: const Color(0xFF00B4FF),
                        size: 20.sp,
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            viewModel.storeName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Commerce & Automation',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              UIHelper.horizontalSpace(8.w),

              // Live Status Pill
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A3326),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: const Color(0xFF135A43),
                    width: 1.r,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6.r,
                      height: 6.r,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00E5A3),
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      viewModel.storeStatus,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00E5A3),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),
          Divider(
            color: const Color(0xFF103355).withValues(alpha: 0.6),
            height: 1,
            thickness: 1,
          ),
          UIHelper.verticalSpace(14.h),

          // 4-Column Metric Stat Row
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  label: 'Orders',
                  value: '${viewModel.totalOrders}',
                  color: const Color(0xFF1058FF),
                ),
              ),
              _buildStatDivider(),
              Expanded(
                child: _buildStatItem(
                  label: 'Products',
                  value: '${viewModel.totalProducts}',
                  color: const Color(0xFF00E5A3),
                ),
              ),
              _buildStatDivider(),
              Expanded(
                child: _buildStatItem(
                  label: 'Clients',
                  value: '1.4k',
                  color: const Color(0xFF8B5CF6),
                ),
              ),
              _buildStatDivider(),
              Expanded(
                child: _buildStatItem(
                  label: 'Replies',
                  value: '${viewModel.totalSavedReplies}',
                  color: const Color(0xFFFFA726),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        UIHelper.verticalSpace(2.h),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 5.r,
                height: 5.r,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              UIHelper.horizontalSpace(4.w),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.60),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 28.h,
      color: const Color(0xFF103355).withValues(alpha: 0.5),
    );
  }
}
