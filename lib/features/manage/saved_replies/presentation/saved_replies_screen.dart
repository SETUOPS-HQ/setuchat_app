import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../models/saved_reply_model.dart';
import '../view_models/saved_replies_view_model.dart';
import 'widgets/saved_replies_header.dart';
import 'widgets/saved_reply_card.dart';
import 'widgets/saved_reply_dialog.dart';

class SavedRepliesScreen extends StatelessWidget {
  const SavedRepliesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SavedRepliesViewModel>(
      create: (_) => locator.isRegistered<SavedRepliesViewModel>()
          ? locator<SavedRepliesViewModel>()
          : SavedRepliesViewModel(),
      child: const _SavedRepliesViewContent(),
    );
  }
}

class _SavedRepliesViewContent extends StatelessWidget {
  const _SavedRepliesViewContent();

  void _confirmDelete(
    BuildContext context,
    SavedRepliesViewModel viewModel,
    SavedReplyModel reply,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F1B28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: Color(0xFF1E354F), width: 1),
        ),
        title: Text(
          'Delete Saved Reply',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "${reply.title}" (${reply.formattedShortcut})? This response won\'t appear in quick suggestions anymore.',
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
              viewModel.deleteReply(reply.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF381216),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    side: const BorderSide(
                      color: Color(0xFFFF5252),
                      width: 0.8,
                    ),
                  ),
                  margin:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  duration: const Duration(seconds: 2),
                  content: Text(
                    'Saved reply "${reply.title}" deleted',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5252),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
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
    final viewModel = context.watch<SavedRepliesViewModel>();
    final replies = viewModel.filteredReplies;

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header (Back button, Title, Subtitle, Search bar, + New Reply button)
            SavedRepliesHeader(viewModel: viewModel),

            // 2. Body List or Empty State
            Expanded(
              child: replies.isEmpty
                  ? _buildEmptyState(context, viewModel)
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 30.h),
                      itemCount: replies.length,
                      itemBuilder: (context, index) {
                        final reply = replies[index];
                        return SavedReplyCard(
                          reply: reply,
                          onEdit: () => SavedReplyDialog.show(
                            context,
                            viewModel,
                            existingReply: reply,
                          ),
                          onDelete: () =>
                              _confirmDelete(context, viewModel, reply),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    SavedRepliesViewModel viewModel,
  ) {
    final hasSearch = viewModel.searchQuery.isNotEmpty;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: const Color(0xFF0F2236),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF1B4168),
                  width: 1.r,
                ),
              ),
              child: Icon(
                hasSearch
                    ? Icons.search_off_rounded
                    : Icons.quickreply_outlined,
                size: 40.sp,
                color: const Color(0xFF00C7F2),
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              hasSearch ? 'No matches found' : 'No saved replies yet',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              hasSearch
                  ? 'We couldn\'t find any saved replies matching "${viewModel.searchQuery}". Try a different keyword.'
                  : 'Create pre-written responses to reply to customers quickly with a shortcut in chat.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                color: Colors.white.withValues(alpha: 0.55),
                height: 1.45,
              ),
            ),
            UIHelper.verticalSpace(18.h),
            if (hasSearch)
              OutlinedButton.icon(
                onPressed: () => viewModel.clearSearch(),
                icon: Icon(
                  Icons.clear_rounded,
                  size: 15.sp,
                  color: const Color(0xFF00C7F2),
                ),
                label: Text(
                  'Clear Search',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: const Color(0xFF00C7F2),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF1B4168)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  backgroundColor: const Color(0xFF0A1828),
                ),
              )
            else
              ElevatedButton.icon(
                onPressed: () => SavedReplyDialog.show(context, viewModel),
                icon: Icon(
                  Icons.add_rounded,
                  size: 16.sp,
                  color: Colors.white,
                ),
                label: Text(
                  'Create First Reply',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C8DF8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 10.h,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
