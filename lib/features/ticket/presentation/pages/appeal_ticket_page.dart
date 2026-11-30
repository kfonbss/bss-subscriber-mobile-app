import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/form_scroll_util.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/core/validator/validators.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/attachment_list_widget.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/attachment_upload_field.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/file_preview_page.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';

/// Appeal against a closed ticket: mobile number, reason and attachments,
/// laid out like Create Ticket.
///
/// UI only for now: there is no appeal API yet, so Done validates the form
/// and shows "New API needed".
class AppealTicketPage extends StatefulWidget {
  /// Ticket number shown in the heading, e.g. 1000000025.
  final int? ticketNo;

  /// Ticket subject shown in the heading, e.g. "User Address Change".
  final String subject;

  const AppealTicketPage({super.key, this.ticketNo, required this.subject});

  @override
  State<AppealTicketPage> createState() => _AppealTicketPageState();
}

class _AppealTicketPageState extends State<AppealTicketPage> {
  static const _maxFileBytes = 5 * 1024 * 1024;
  static const _allowedExtensions = ['gif', 'jpg', 'jpeg', 'png', 'pdf', 'mp4'];

  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController();
  final _reasonController = TextEditingController();
  final _dialogUtil = DialogUtil();
  final List<PlatformFile> _selectedFiles = [];

  @override
  void initState() {
    super.initState();
    _prefillMobileNumber();
  }

  Future<void> _prefillMobileNumber() async {
    final mobile = await PreferenceUtils.getMobileNumber() ?? '';
    if (mounted && _mobileController.text.isEmpty) {
      _mobileController.text = mobile;
    }
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final l10n = context.bssSubL10n;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: _allowedExtensions,
        allowMultiple: true,
      );
      if (result == null || !mounted) return;

      var hasTooLargeFile = false;
      setState(() {
        for (final file in result.files) {
          if (file.path == null) continue;
          if (file.size > _maxFileBytes) {
            hasTooLargeFile = true;
            continue;
          }
          if (!_selectedFiles.any((f) => f.path == file.path)) {
            _selectedFiles.add(file);
          }
        }
      });

      if (hasTooLargeFile) {
        _dialogUtil.showCustomSnackbar(
          content: l10n.fileSizeMustBeLess,
          context: context,
          isError: true,
        );
      }
    } catch (e) {
      if (!mounted) return;
      _dialogUtil.showCustomSnackbar(
        content: l10n.errorPickingFile(e.toString()),
        context: context,
        isError: true,
      );
    }
  }

  void _viewFile(PlatformFile file) {
    if (file.path == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => FilePreviewPage(
              file: File(file.path!),
              fileName: file.name,
              fileExtension: file.extension ?? file.path!.split('.').last,
            ),
      ),
    );
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      // Let the error text lay out before scrolling to it.
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted && _formKey.currentContext != null) {
          FormScrollUtil.scrollToFirstError(_formKey.currentContext!);
        }
      });
      return;
    }

    // TODO(appeal-api): submit ticketNo, mobile number, reason and
    // _selectedFiles once the backend provides the appeal endpoint.
    _dialogUtil.showCustomSnackbar(
      context: context,
      content: context.bssSubL10n.newApiNeeded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    final ticketLabel = [
      if (widget.ticketNo != null) '${widget.ticketNo}',
      if (widget.subject.isNotEmpty) widget.subject,
    ].join(' - ');

    return CommonAppBar(
      onBackPressed: () => Navigator.pop(context),
      title: l10n.appeal,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Heading: "Appeal for 1000000025 - User Address Change"
                      Text.rich(
                        TextSpan(
                          text: '${l10n.appealFor} ',
                          style: _headingStyle,
                          children: [
                            TextSpan(
                              text: ticketLabel,
                              style: _headingStyle.copyWith(
                                color: AppColor.kPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // Mobile Number (label already ends with "*")
                      Text(l10n.mobileNumber, style: _labelStyle),
                      SizedBox(height: 8.h),
                      TextFormField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator:
                            (value) => Validators.validateMobileNumber(
                              value,
                              l10n: l10n,
                            ),
                        style: _inputStyle,
                        decoration: _inputDecoration(l10n.enterMobileNumber),
                      ),
                      SizedBox(height: 20.h),

                      // Reason
                      Text('${l10n.reason}*', style: _labelStyle),
                      SizedBox(height: 8.h),
                      TextFormField(
                        controller: _reasonController,
                        minLines: 5,
                        maxLines: 5,
                        textAlignVertical: TextAlignVertical.top,
                        validator:
                            (value) =>
                                (value == null || value.trim().isEmpty)
                                    ? l10n.pleaseEnterReason
                                    : null,
                        style: _inputStyle,
                        decoration: _inputDecoration(l10n.enterReason),
                      ),
                      SizedBox(height: 20.h),

                      // Attachments
                      AttachmentUploadField(
                        label: l10n.attachments,
                        isMandatory: true,
                        onTap: _pickFile,
                        // Changes with the file count so the field rebuilds
                        // and re-checks after files are added or removed.
                        value: '${_selectedFiles.length}',
                        validator:
                            (_) =>
                                _selectedFiles.isEmpty
                                    ? l10n.pleaseAttachAtLeastOneDocument
                                    : null,
                      ),
                      SizedBox(height: 12.h),
                      AttachmentListWidget(
                        selectedFiles: _selectedFiles,
                        onViewFile: _viewFile,
                        onDeleteFile:
                            (file) =>
                                setState(() => _selectedFiles.remove(file)),
                      ),
                      Text(l10n.ticketFileInstructions, style: _hintStyle),
                    ],
                  ),
                ),
              ),
            ),

            // Cancel / Done (fixed at the bottom)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: l10n.cancel,
                      borderRadius: 10,
                      height: 52.h,
                      icon: const Icon(Icons.cancel_outlined),
                      textStyle: _buttonStyle,
                      onClicked: () => Navigator.pop(context),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: PrimaryButton(
                      label: l10n.done,
                      isLoading: false,
                      borderRadius: 10,
                      height: 52.h,
                      icon: const Icon(
                        Icons.arrow_circle_right_outlined,
                        color: Colors.white,
                      ),
                      textStyle: _buttonStyle.copyWith(color: Colors.white),
                      onClicked: _submit,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Styles ──────────────────────────────────────────────────────────────
  InputDecoration _inputDecoration(String hint) {
    OutlineInputBorder border(Color? color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide:
          color == null ? BorderSide.none : BorderSide(color: color, width: 1),
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: _placeholderStyle,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border(null),
      enabledBorder: border(null),
      focusedBorder: border(AppColor.kPrimaryColor),
      errorBorder: border(AppColor.kErrorRed),
      focusedErrorBorder: border(AppColor.kErrorRed),
      errorStyle: _errorStyle,
    );
  }

  static final _headingStyle = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColor.kTextSecondaryDark,
    fontFamily: 'GeneralSans',
  );
  static const _labelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColor.kTextSecondaryDark,
    fontFamily: 'GeneralSans',
  );
  static const _inputStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColor.kNearBlack,
    fontFamily: 'GeneralSans',
  );
  static const _placeholderStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColor.kTextFiledPlaceholderColor,
    fontFamily: 'GeneralSans',
  );
  static const _errorStyle = TextStyle(
    fontSize: 12,
    color: AppColor.kErrorRed,
    fontFamily: 'GeneralSans',
  );
  static const _hintStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
    color: AppColor.kTextFiledPlaceholderColor,
    fontFamily: 'GeneralSans',
  );
  static const _buttonStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFamily: 'GeneralSans',
  );
}
