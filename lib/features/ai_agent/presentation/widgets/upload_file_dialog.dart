import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class UploadFileDialog extends StatefulWidget {
  final Function(String fileName, String? title, String fileSize) onUpload;
  final Future<FilePickerResult?> Function()? customPicker;

  const UploadFileDialog({
    super.key,
    required this.onUpload,
    this.customPicker,
  });

  static Future<void> show(
    BuildContext context, {
    required Function(String fileName, String? title, String fileSize) onUpload,
    Future<FilePickerResult?> Function()? customPicker,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (ctx) => UploadFileDialog(
        onUpload: onUpload,
        customPicker: customPicker,
      ),
    );
  }

  @override
  State<UploadFileDialog> createState() => _UploadFileDialogState();
}

class _UploadFileDialogState extends State<UploadFileDialog> {
  final _titleController = TextEditingController();
  String? _selectedFileName;
  String _selectedFileSize = '1.4 MB';
  String? _errorText;
  bool _isPicking = false;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickFileFromDevice() async {
    if (_isPicking) return;
    setState(() {
      _isPicking = true;
      _errorText = null;
    });

    try {
      FilePickerResult? result;

      if (widget.customPicker != null) {
        result = await widget.customPicker!();
      } else {
        try {
          result = await FilePicker.pickFiles(
            type: FileType.custom,
            allowedExtensions: [
              'pdf',
              'txt',
              'docx',
              'doc',
              'csv',
              'xlsx',
              'xls',
              'json',
              'md',
            ],
            allowMultiple: false,
          );
        } on MissingPluginException {
          rethrow;
        } catch (_) {
          // Fallback to FileType.any if custom mime filtering is restricted
          result = await FilePicker.pickFiles(
            type: FileType.any,
            allowMultiple: false,
          );
        }
      }

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        final sizeFormatted = _formatFileSize(file.size);

        setState(() {
          _selectedFileName = file.name;
          _selectedFileSize = sizeFormatted;
          _errorText = null;
          if (_titleController.text.trim().isEmpty) {
            _titleController.text =
                file.name.replaceAll(RegExp(r'\.[a-zA-Z0-9]+$'), '');
          }
        });
      }
    } on MissingPluginException {
      setState(() {
        _errorText =
            'Native plugin rebuild required. Please stop and re-run the app (flutter run) from terminal to compile file_picker.';
      });
    } catch (e) {
      setState(() {
        _errorText = 'Could not open file manager: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPicking = false;
        });
      }
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  void _clearSelectedFile() {
    setState(() {
      _selectedFileName = null;
      _errorText = null;
    });
  }

  void _handleSubmit() {
    if (_selectedFileName == null) {
      setState(() {
        _errorText = 'Please select a file to upload';
      });
      return;
    }

    widget.onUpload(
      _selectedFileName!,
      _titleController.text.trim(),
      _selectedFileSize,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    final availableHeight = mediaQuery.size.height - keyboardHeight - 32.h;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: availableHeight,
            maxWidth: 420.w,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF0D1924),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.55),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title (No cross icon as per strict rule)
                  Text(
                    'Upload Document',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    'Upload documents your AI reads to answer questions.',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                  UIHelper.verticalSpace(18.h),

                  // File upload dropzone / selection box (Taps to open phone's native file manager)
                  GestureDetector(
                    onTap: _pickFileFromDevice,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 20.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF051017),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: _selectedFileName != null
                              ? AppColors.c0C8DF8
                              : Colors.white.withValues(alpha: 0.15),
                          style: BorderStyle.solid,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 48.r,
                            height: 48.r,
                            decoration: BoxDecoration(
                              color: AppColors.c0C8DF8.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: _isPicking
                                ? SizedBox(
                                    width: 22.r,
                                    height: 22.r,
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          AppColors.c0C8DF8,
                                        ),
                                      ),
                                    ),
                                  )
                                : Icon(
                                    _selectedFileName != null
                                        ? Icons.check_circle_rounded
                                        : Icons.folder_open_rounded,
                                    color: AppColors.c0C8DF8,
                                    size: 26.sp,
                                  ),
                          ),
                          UIHelper.verticalSpace(12.h),
                          Text(
                            _selectedFileName ?? 'Tap to browse & select file',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.sp,
                              fontWeight: _selectedFileName != null
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: _selectedFileName != null
                                  ? Colors.white
                                  : AppColors.c0C8DF8,
                            ),
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            _selectedFileName != null
                                ? '$_selectedFileSize • Tap to change file'
                                : 'Supports .pdf, .txt, .docx, .csv, .xlsx (Max 10MB)',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.sp,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          if (_selectedFileName != null) ...[
                            UIHelper.verticalSpace(10.h),
                            GestureDetector(
                              onTap: _clearSelectedFile,
                              behavior: HitTestBehavior.opaque,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  'Clear selection',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.sp,
                                    color: const Color(0xFFFF5252),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  if (_errorText != null) ...[
                    UIHelper.verticalSpace(10.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF5252).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: const Color(0xFFFF5252).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        _errorText!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5.sp,
                          color: const Color(0xFFFF7B7B),
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],

                  UIHelper.verticalSpace(16.h),

                  // Title (Optional)
                  Text(
                    'Title (Optional)',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF051017),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: TextField(
                      controller: _titleController,
                      scrollPadding: EdgeInsets.only(bottom: 90.h, top: 20.h),
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'e.g. Product Catalog 2026',
                        hintStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),

                  // Action Buttons: Cancel and Upload File
                  Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 10.h,
                              ),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          ElevatedButton(
                            onPressed: _handleSubmit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.c0C8DF8,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 12.h,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              'Upload File',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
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
