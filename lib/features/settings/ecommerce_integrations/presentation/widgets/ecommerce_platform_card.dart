import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';
import '../../models/ecommerce_models.dart';

class EcommercePlatformCard extends StatelessWidget {
  final EcommercePlatform platform;
  final String title;
  final String description;
  final String buttonLabel;
  final Color brandColor;
  final Widget brandIcon;
  final VoidCallback onConnect;

  const EcommercePlatformCard({
    super.key,
    required this.platform,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.brandColor,
    required this.brandIcon,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Brand Icon & Platform Tag
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: brandColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: brandColor.withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                alignment: Alignment.center,
                child: brandIcon,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF13253B),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: const Color(0xFF1F3A5B),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  'E-commerce',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white60,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(14.h),

          // Platform Title
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15.5.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.2,
            ),
          ),

          UIHelper.verticalSpace(6.h),

          // Description
          Text(
            description,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.65),
              height: 1.45,
            ),
          ),

          UIHelper.verticalSpace(16.h),

          // Connect Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onConnect,
              icon: Icon(
                Icons.add_rounded,
                size: 17.sp,
                color: brandColor,
              ),
              label: Text(
                buttonLabel,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: brandColor,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: brandColor.withValues(alpha: 0.08),
                side: BorderSide(color: brandColor.withValues(alpha: 0.5), width: 0.8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
