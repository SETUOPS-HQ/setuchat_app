import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../models/knowledge_source.dart';
import '../../view_models/ai_agent_view_model.dart';
import 'add_website_dialog.dart';
import 'upload_file_dialog.dart';

class KnowledgeBaseView extends StatelessWidget {
  const KnowledgeBaseView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 90.h),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title & Subtitle
          Text(
            'Business Knowledge Sources',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'Websites and documents your AI reads to answer customer questions accurately.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.6),
              height: 1.4,
            ),
          ),
          UIHelper.verticalSpace(14.h),

          // Action Buttons: + Add Website & + Upload File
          Row(
            children: [
              // + Add Website Button
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    AddWebsiteDialog.show(
                      context,
                      onAdd: (url, title) {
                        viewModel.addWebsiteSource(url: url, title: title);
                      },
                    );
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1924),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                        width: 1,
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.language_rounded,
                            size: 16.sp,
                            color: Colors.white,
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Text(
                            '+ Add Website',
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
              ),

              UIHelper.horizontalSpace(10.w),

              // + Upload File Button
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    UploadFileDialog.show(
                      context,
                      onUpload: (fileName, title, fileSize) {
                        viewModel.addFileSource(
                          fileName: fileName,
                          title: title,
                          fileSize: fileSize,
                        );
                      },
                    );
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.c0C8DF8,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.c0C8DF8.withValues(alpha: 0.28),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            size: 16.sp,
                            color: Colors.white,
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Text(
                            '+ Upload File',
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
              ),
            ],
          ),

          UIHelper.verticalSpace(18.h),

          // Knowledge Sources Container (Empty State OR Connected List)
          if (viewModel.sources.isEmpty)
            _buildEmptyStateCard(context)
          else
            _buildConnectedSourcesList(context, viewModel),
        ],
      ),
    );
  }

  Widget _buildEmptyStateCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 38.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1924),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_stories_outlined,
              size: 24.sp,
              color: Colors.white.withValues(alpha: 0.4),
            ),
          ),
          UIHelper.verticalSpace(14.h),
          Text(
            'No knowledge sources connected yet. Add your store website or upload a catalog file.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.5),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectedSourcesList(
    BuildContext context,
    AiAgentViewModel viewModel,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Connected Sources (${viewModel.sources.length})',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
        UIHelper.verticalSpace(10.h),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: viewModel.sources.length,
          separatorBuilder: (_, _) => UIHelper.verticalSpace(10.h),
          itemBuilder: (context, index) {
            final source = viewModel.sources[index];
            return _buildSourceCard(context, source, viewModel);
          },
        ),
      ],
    );
  }

  Widget _buildSourceCard(
    BuildContext context,
    KnowledgeSource source,
    AiAgentViewModel viewModel,
  ) {
    final isWeb = source.type == KnowledgeSourceType.website;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1924),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon Container
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: isWeb
                  ? const Color(0xFF078DFB).withValues(alpha: 0.12)
                  : const Color(0xFF01D4F2).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              isWeb ? Icons.language_rounded : Icons.description_outlined,
              size: 20.sp,
              color: isWeb ? const Color(0xFF078DFB) : const Color(0xFF01D4F2),
            ),
          ),
          UIHelper.horizontalSpace(12.w),

          // Title & Subtitle / URL
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  source.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(2.h),
                Text(
                  source.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.sp,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),

          UIHelper.horizontalSpace(8.w),

          // Status Badge: Synced
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFF00E676).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 5.r,
                  height: 5.r,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00E676),
                    shape: BoxShape.circle,
                  ),
                ),
                UIHelper.horizontalSpace(4.w),
                Text(
                  source.status,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF00E676),
                  ),
                ),
              ],
            ),
          ),

          UIHelper.horizontalSpace(8.w),

          // Remove Button
          GestureDetector(
            onTap: () {
              viewModel.removeSource(source.id);
            },
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.all(4.r),
              child: Icon(
                Icons.delete_outline_rounded,
                size: 18.sp,
                color: Colors.white.withValues(alpha: 0.45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
