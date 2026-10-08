import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../helpers/ui_helpers.dart';
import '../../view_models/saved_replies_view_model.dart';
import 'saved_reply_dialog.dart';

class SavedRepliesHeader extends StatefulWidget {
  final SavedRepliesViewModel viewModel;

  const SavedRepliesHeader({
    super.key,
    required this.viewModel,
  });

  @override
  State<SavedRepliesHeader> createState() => _SavedRepliesHeaderState();
}

class _SavedRepliesHeaderState extends State<SavedRepliesHeader> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController =
        TextEditingController(text: widget.viewModel.searchQuery);
  }

  @override
  void didUpdateWidget(covariant SavedRepliesHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.searchQuery != _searchController.text) {
      _searchController.text = widget.viewModel.searchQuery;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalCount = widget.viewModel.totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Top Bar: Back Button, Title & Count Badge
        Padding(
          padding: EdgeInsets.fromLTRB(12.w, 8.h, 16.w, 4.h),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20.sp,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                splashRadius: 20.r,
              ),
              UIHelper.horizontalSpace(12.w),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Saved Replies',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10263D),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: const Color(0xFF1B446D),
                          width: 0.8.r,
                        ),
                      ),
                      child: Text(
                        '$totalCount ${totalCount == 1 ? 'Reply' : 'Replies'}',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00C7F2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // 2. Subtitle
        Padding(
          padding: EdgeInsets.only(left: 48.w, right: 16.w, bottom: 12.h),
          child: Text(
            'Quick responses to insert in chat by typing /shortcut',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.6),
              height: 1.35,
            ),
          ),
        ),

        // 3. Search and "+ New Reply" Action Row
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
          child: Row(
            children: [
              // Search Input Field
              Expanded(
                child: Container(
                  height: 42.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF08121D),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF192E47),
                      width: 1.r,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => widget.viewModel.setSearchQuery(val),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5.sp,
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search replies...',
                      hintStyle: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: Colors.white30,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: Colors.white38,
                        size: 18.sp,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear_rounded,
                                color: Colors.white38,
                                size: 16.sp,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                widget.viewModel.clearSearch();
                              },
                              splashRadius: 14.r,
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                      isDense: true,
                    ),
                  ),
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              // "+ New Reply" Button
              ElevatedButton(
                onPressed: () =>
                    SavedReplyDialog.show(context, widget.viewModel),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C8DF8),
                  elevation: 2,
                  shadowColor: const Color(0xFF0C8DF8).withValues(alpha: 0.35),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.add_rounded,
                      size: 17.sp,
                      color: Colors.white,
                    ),
                    UIHelper.horizontalSpace(4.w),
                    Text(
                      'New Reply',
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
            ],
          ),
        ),
      ],
    );
  }
}
