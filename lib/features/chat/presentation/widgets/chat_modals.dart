import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../view_models/chat_view_model.dart';
import 'dialogs/book_appointment_dialog.dart';
import 'dialogs/create_order_dialog.dart';
import 'dialogs/customer_intelligence_sheet.dart';

class ChatModals {
  static void showQuickActionsSheet(BuildContext context, ChatViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF081A2A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        side: const BorderSide(color: Color(0xFF14385A), width: 1.0),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                UIHelper.verticalSpace(14.h),
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(14.h),
                // Grid of 4 actions: Book / Order, Assign, Tag, Customer Details
                Row(
                  children: [
                    Expanded(
                      child: _buildActionTile(
                        icon: viewModel.isAppointment
                            ? Icons.calendar_month_rounded
                            : Icons.shopping_bag_outlined,
                        color: const Color(0xFF00E676),
                        title: viewModel.isAppointment ? 'Book' : 'Order',
                        subtitle: viewModel.isAppointment
                            ? 'Schedule service'
                            : 'Create order',
                        onTap: () {
                          Navigator.pop(ctx);
                          showBookingDialog(context, viewModel);
                        },
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: _buildActionTile(
                        icon: Icons.person_add_alt_1_rounded,
                        color: const Color(0xFF0075FF),
                        title: 'Assign',
                        subtitle: viewModel.assignedAgent,
                        onTap: () {
                          Navigator.pop(ctx);
                          showAssignDialog(context, viewModel);
                        },
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(10.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildActionTile(
                        icon: Icons.local_offer_outlined,
                        color: const Color(0xFFFFB300),
                        title: 'Tags (${viewModel.currentTags.length})',
                        subtitle: 'Categorize chat',
                        onTap: () {
                          Navigator.pop(ctx);
                          showTagsDialog(context, viewModel);
                        },
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: _buildActionTile(
                        icon: Icons.badge_outlined,
                        color: const Color(0xFF00E5FF),
                        title: 'Customer Info',
                        subtitle: 'Profile & metadata',
                        onTap: () {
                          Navigator.pop(ctx);
                          showCustomerDetailsSheet(context, viewModel);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildActionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: const Color(0xFF0B2238),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xFF143B60), width: 0.8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32.r,
              height: 32.r,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 16.sp),
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            UIHelper.verticalSpace(2.h),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showBookingDialog(BuildContext context, ChatViewModel viewModel) {
    if (viewModel.isAppointment) {
      showBookAppointmentDialog(context, viewModel);
    } else {
      showCreateOrderDialog(context, viewModel);
    }
  }

  static void showCreateOrderDialog(BuildContext context, ChatViewModel viewModel) {
    CreateOrderDialog.show(context, viewModel);
  }

  static void showBookAppointmentDialog(BuildContext context, ChatViewModel viewModel) {
    BookAppointmentDialog.show(context, viewModel);
  }

  static void showAssignDialog(BuildContext context, ChatViewModel viewModel) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF081827),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: const BorderSide(color: Color(0xFF163C62), width: 1.0),
          ),
          title: Text(
            'Assign Conversation',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: viewModel.availableAgents.map((agent) {
              final isAssigned = viewModel.assignedAgent == agent;
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8.r),
                  onTap: () {
                    viewModel.assignAgent(agent);
                    Navigator.pop(ctx);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_circle_outlined,
                          color: isAssigned ? const Color(0xFF00E5FF) : Colors.white70,
                          size: 22.sp,
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Expanded(
                          child: Text(
                            agent,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.5.sp,
                              color: isAssigned ? const Color(0xFF00E5FF) : Colors.white,
                              fontWeight: isAssigned ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ),
                        if (isAssigned)
                          Icon(Icons.check_circle_rounded, color: const Color(0xFF00E5FF), size: 18.sp),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  static void showTagsDialog(BuildContext context, ChatViewModel viewModel) {
    final tagInputController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF081827),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
                side: const BorderSide(color: Color(0xFF163C62), width: 1.0),
              ),
              title: Text(
                'Conversation Tags',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 6.h,
                    children: viewModel.currentTags.map((tag) {
                      return Chip(
                        label: Text(tag, style: TextStyle(fontSize: 11.sp, color: Colors.white)),
                        backgroundColor: const Color(0xFF0E2A44),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          side: const BorderSide(color: Color(0xFF194974), width: 0.8),
                        ),
                      );
                    }).toList(),
                  ),
                  UIHelper.verticalSpace(14.h),
                  TextField(
                    controller: tagInputController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Add new tag...',
                      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.add_circle, color: Color(0xFF0075FF)),
                        onPressed: () {
                          if (tagInputController.text.trim().isNotEmpty) {
                            viewModel.addTag(tagInputController.text.trim());
                            tagInputController.clear();
                            setState(() {});
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done', style: TextStyle(color: Color(0xFF0075FF))),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static void showCustomerDetailsSheet(BuildContext context, ChatViewModel viewModel) {
    CustomerIntelligenceSheet.show(context, viewModel);
  }

  static void showCatalogModal(BuildContext context, ChatViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF081A2A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        side: const BorderSide(color: Color(0xFF14385A), width: 1.0),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                UIHelper.verticalSpace(14.h),
                Text(
                  'Insert Service / Product from Catalog',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(12.h),
                ListView.separated(
                  shrinkWrap: true,
                  itemCount: viewModel.catalogServices.length,
                  separatorBuilder: (_, index) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    final item = viewModel.catalogServices[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(ctx);
                        viewModel.sendCatalogService(item);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0C243C),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: const Color(0xFF16446E), width: 0.8),
                        ),
                        child: Row(
                          children: [
                            Text(item.icon, style: TextStyle(fontSize: 24.sp)),
                            UIHelper.horizontalSpace(12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    item.description,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.sp,
                                      color: Colors.white.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            UIHelper.horizontalSpace(8.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0075FF),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                item.price,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showFileUploadModal(BuildContext context, ChatViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF081A2A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        side: const BorderSide(color: Color(0xFF14385A), width: 1.0),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 36.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                UIHelper.verticalSpace(14.h),
                _buildAttachmentOption(
                  icon: Icons.photo_library_outlined,
                  iconColor: const Color(0xFF00E5FF),
                  title: 'Photo & Video Library',
                  onTap: () {
                    Navigator.pop(ctx);
                    viewModel.sendMessage('📷 [Attached Photo: document_scan.jpg]');
                  },
                ),
                _buildAttachmentOption(
                  icon: Icons.camera_alt_outlined,
                  iconColor: const Color(0xFF00E676),
                  title: 'Take Photo',
                  onTap: () {
                    Navigator.pop(ctx);
                    viewModel.sendMessage('📷 [Attached Photo: camera_capture.jpg]');
                  },
                ),
                _buildAttachmentOption(
                  icon: Icons.description_outlined,
                  iconColor: const Color(0xFFFFB300),
                  title: 'Upload Document / PDF',
                  onTap: () {
                    Navigator.pop(ctx);
                    viewModel.sendMessage('📄 [Attached Document: quotation_specs.pdf]');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildAttachmentOption({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 24.sp),
              UIHelper.horizontalSpace(14.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
