import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/manage_topic_item.dart';

class ManageTopicCard extends StatelessWidget {
  final ManageTopicItem topic;
  final VoidCallback onTap;

  const ManageTopicCard({
    super.key,
    required this.topic,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 14.h),
      decoration: BoxDecoration(
        color: const Color(0xFF07192C),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF103355),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: topic.accentColor.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          splashColor: topic.accentColor.withValues(alpha: 0.12),
          highlightColor: topic.accentColor.withValues(alpha: 0.06),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header: Icon + Title & Tag + Arrow Button
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Themed Icon Box
                    Container(
                      width: 44.r,
                      height: 44.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: topic.accentColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: topic.accentColor.withValues(alpha: 0.35),
                          width: 1.r,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: topic.accentColor.withValues(alpha: 0.20),
                            blurRadius: 12,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        topic.icon,
                        color: topic.accentColor,
                        size: 22.sp,
                      ),
                    ),

                    UIHelper.horizontalSpace(12.w),

                    // Title & Tag Badge
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  topic.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16.5.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ),
                              UIHelper.horizontalSpace(8.w),
                              // Category Tag
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 7.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: topic.accentColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(6.r),
                                  border: Border.all(
                                    color: topic.accentColor.withValues(alpha: 0.25),
                                    width: 0.8.r,
                                  ),
                                ),
                                child: Text(
                                  topic.tag,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9.5.sp,
                                    fontWeight: FontWeight.w600,
                                    color: topic.accentColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(2.h),
                          // Live Metric Badge
                          Text(
                            topic.badgeText,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: topic.accentColor.withValues(alpha: 0.90),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Right Arrow Indicator
                    Container(
                      width: 32.r,
                      height: 32.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C243B),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF1B456C),
                          width: 1.r,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 13.sp,
                      ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(12.h),

                // Subtitle description
                Text(
                  topic.subtitle,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.65),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
