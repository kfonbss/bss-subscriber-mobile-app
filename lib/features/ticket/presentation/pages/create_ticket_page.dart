import 'dart:io';

import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/ticket/data/model/submit_ticket_req.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/subject_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/ticket_category_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/repository/ticket_repository.dart';
import 'package:kfon_subscriber/core/validator/validators.dart';
import 'package:kfon_subscriber/features/ticket/presentation/bloc/ticket_bloc.dart';
import 'package:kfon_subscriber/features/ticket/presentation/bloc/ticket_event.dart';
import 'package:kfon_subscriber/features/ticket/presentation/bloc/ticket_state.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/attachment_upload_field.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/common_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/common_radio_button.dart';
import 'package:kfon_subscriber/shared/widgets/file_preview_page.dart';
import 'package:kfon_subscriber/core/util/form_scroll_util.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/subject_picker_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/priority_picker_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/attachment_list_widget.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/gst_pan_details_section.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/ticket_success_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/shimmer_base.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';

class CreateTicketPage extends StatefulWidget {
  const CreateTicketPage({super.key});

  /// Shows Select Priority (LD and KFON). Set to false to hide it; tickets
  /// are then sent without a priority.
  static const showPriority = true;

  @override
  State<CreateTicketPage> createState() => _CreateTicketPageState();
}

const int _kTicketRemarksMaxLength = 500;

class _CreateTicketPageState extends State<CreateTicketPage> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _priorityController = TextEditingController();
  final TextEditingController _subscriberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> _remarksFormFieldKey =
      GlobalKey<FormFieldState<String>>();
  final _gstPanSectionKey = GlobalKey<GstPanDetailsSectionState>();
  SubjectEntity? _selectedSubject;
  final List<PlatformFile> _selectedFiles = [];
  final TicketBloc _ticketBloc = TicketBloc(
    ticketRepository: sl<TicketRepository>(),
  );
  final DialogUtil _dialogUtil = DialogUtil();
  TicketCategoryEntity? _selectedCategory;
  String? _selectedPriorityCode;

  /// Toggle category UI style without removing the old implementation.
  /// When `true`: dropdown field + bottom sheet (radio inside).
  /// When `false`: inline radio selection (old UI).
  bool useCategoryDropdown = true;

  // SubscriberPickerItem? _selectedSubscriber;

  bool _isAllowedCategory(TicketCategoryEntity category) {
    String normalize(String value) =>
        value.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

    final normalizedName = normalize(category.name);
    final normalizedLocalName = normalize(category.nameInLocal);
    final normalizedCode = normalize(category.code);

    bool isComplaintRegistration(String value) =>
        value.contains('complaintregistration') ||
        (value.contains('complaint') && value.contains('registration')) ||
        value == 'complaint' ||
        value.contains('complaint');
    bool isRequest(String value) =>
        value == 'request' || value.contains('request');

    return isComplaintRegistration(normalizedName) ||
        isComplaintRegistration(normalizedLocalName) ||
        isComplaintRegistration(normalizedCode) ||
        isRequest(normalizedName) ||
        isRequest(normalizedLocalName) ||
        isRequest(normalizedCode);
  }

  static String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  /// GST/PAN inputs show only for category "Request" + subject
  /// GST_PAN_UPDATION ("GST and PAN Updation").
  bool get _isGstPanUpdation {
    final category = _selectedCategory;
    final subject = _selectedSubject;
    if (category == null || subject == null) return false;

    final isRequest = [
      category.name,
      category.nameInLocal,
      category.code,
    ].any((v) => _normalize(v).contains('request'));
    final isGstPanSubject =
        subject.code.trim().toUpperCase() == 'GST_PAN_UPDATION' ||
        _normalize(subject.name) == 'gstandpanupdation';
    return isRequest && isGstPanSubject;
  }

  String _categoryLabel(TicketCategoryEntity category) {
    final name = category.name.trim();
    final localName = category.nameInLocal.trim();
    if (name.isNotEmpty) return name;
    if (localName.isNotEmpty) return localName;
    return '-';
  }

  @override
  void initState() {
    super.initState();
    // Determine customer type code based on user role
    final customerTypeCode = 'SUBSCRIBERS';
    _ticketBloc.add(LoadCustomerTypeId(code: customerTypeCode));
    _ticketBloc.add(const LoadCategories());
    _descriptionController.addListener(_syncRemarksFormField);
  }

  void _syncRemarksFormField() {
    _remarksFormFieldKey.currentState?.didChange(_descriptionController.text);
  }

  @override
  void dispose() {
    _descriptionController.removeListener(_syncRemarksFormField);
    _descriptionController.dispose();
    _subjectController.dispose();
    _categoryController.dispose();
    _priorityController.dispose();
    _subscriberController.dispose();
    super.dispose();
  }

  static const _railwireImageTypes = {'jpg', 'jpeg', 'png'};
  /// RailWire's `create_new_ticket` refuses files over 2MB.
  static const _railwireMaxImageBytes = 2 * 1024 * 1024;

  /// RailWire, as in the old app: one image from the gallery. Picking again
  /// replaces it.
  Future<void> _pickRailwireImage() async {
    final l10n = context.bssSubL10n;
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      final file = result?.files.firstOrNull;
      if (file == null || file.path == null || !mounted) return;

      final extension =
          (file.extension ?? file.path!.split('.').last).toLowerCase();
      final error =
          !_railwireImageTypes.contains(extension)
              ? l10n.railwireTicketImageTypeError
              : file.size > _railwireMaxImageBytes
              ? l10n.railwireFileSizeMustBeLess
              : null;
      if (error != null) {
        _dialogUtil.showCustomSnackbar(
          content: error,
          context: context,
          isError: true,
        );
        return;
      }

      _selectedFiles
        ..clear()
        ..add(file);
      _ticketBloc.add(const OnFileSelect());
      _formKey.currentState?.validate();
    } catch (e) {
      if (mounted) {
        _dialogUtil.showCustomSnackbar(
          content: l10n.errorPickingFile(e.toString()),
          context: context,
          isError: true,
        );
      }
    }
  }

  Future<void> _pickFile() async {
    if (ApiUrls.isRailwire) return _pickRailwireImage();
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['gif', 'jpg', 'jpeg', 'png', 'pdf', 'mp4'],
        allowMultiple: true,
      );

      if (result != null) {
        final l10n = context.bssSubL10n;
        bool hasTooLargeFile = false;

        for (final file in result.files) {
          if (file.path != null) {
            // Check file size (5MB = 5 * 1024 * 1024 bytes)
            if (file.size > 5 * 1024 * 1024) {
              hasTooLargeFile = true;
              continue;
            }
            if (!_selectedFiles.any((f) => f.path == file.path)) {
              _selectedFiles.add(file);
            }
          }
        }

        if (hasTooLargeFile && mounted) {
          _dialogUtil.showCustomSnackbar(
            content: l10n.fileSizeMustBeLess,
            context: context,
            isError: true,
          );
        }

        if (_selectedFiles.isNotEmpty) {
          _ticketBloc.add(const OnFileSelect());
          _formKey.currentState?.validate();
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = context.bssSubL10n;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorPickingFile(e.toString()))),
        );
      }
    }
  }

  void _viewFile(PlatformFile file) {
    if (file.path == null) return;

    final String extension = file.extension ?? file.path!.split('.').last;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => FilePreviewPage(
              file: File(file.path!),
              fileName: file.name,
              fileExtension: extension,
            ),
      ),
    );
  }

  void _showPriorityPicker() {
    showAppModalBottomSheet(
      context: context,
      isScrollControlled: false,
      builder:
          (context) => PriorityPickerSheet(
            ticketBloc: _ticketBloc,
            selectedPriority: _selectedPriorityCode,
            onPrioritySelected: (priority) {
              setState(() {
                _selectedPriorityCode = priority.code;
                _priorityController.text = priority.name;
              });
            },
          ),
    );
  }

  /*void _showSubscriberPicker() {
    showAppModalBottomSheet(
      context: context,
      isScrollControlled: false,
      builder: (context) => SubscriberPickerSheet(
        selectedSubscriberId: _selectedSubscriber?.id,
        onSubscriberSelected: (subscriber) {
          setState(() {
            _selectedSubscriber = subscriber;
            _subscriberController.text = subscriber.name;
          });
        },
      ),
    );
  }*/

  void _showSubjectPicker() {
    if (_selectedCategory == null) {
      _dialogUtil.showCustomSnackbar(
        content: '${context.bssSubL10n.selectCategory} first.',
        context: context,
        isError: true,
      );
      return;
    }

    showAppModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeAreaScroll: false, // Prevents full-sheet scrolling
      builder:
          (context) => SubjectPickerSheet(
            ticketBloc: _ticketBloc,
            selectedSubjectId: _selectedSubject?.id,
            onSubjectSelected: (subject) {
              setState(() {
                _selectedSubject = subject;
                _subjectController.text = subject.name;
              });
            },
          ),
    );
  }

  Future<void> _submitTicket() async {
    if (_formKey.currentState?.validate() ?? false) {
      // Get the resolved customerTypeId UUID from master state
      final masterState = _ticketBloc.state;
      final customerTypeId =
          masterState is TicketMasterDataState
              ? masterState.customerTypeId
              : null;

      if (customerTypeId == null) {
        _dialogUtil.showCustomSnackbar(
          content: context.bssSubL10n.customerTypeCouldNotBeResolved,
          context: context,
          isError: true,
        );
        return;
      }
      //
      final customerId = await PreferenceUtils.getUserId() ?? '';
      final customerName = await PreferenceUtils.getUserName() ?? '';
      final mobileNumber = await PreferenceUtils.getMobileNumber() ?? '';
      final gstinDetails =
          _isGstPanUpdation
              ? _gstPanSectionKey.currentState?.buildRequest()
              : null;

      _ticketBloc.add(
        OnSubmitTicket(
          params: SubmitTicketReq(
            subjectId: _selectedSubject!.id,
            subjectCode: _selectedSubject!.code,
            ticketCategory: _selectedCategory!.id,
            mobileNumber: mobileNumber,
            gstinDetails: gstinDetails,
            priority: _selectedPriorityCode,
            remarks: _descriptionController.text,
            customerType: customerTypeId,
            // ← resolved UUID
            customerId: customerId,
            customerName: customerName,
            subjectResolve: _selectedSubject!.escalationTime,
            files: _selectedFiles.isNotEmpty ? _selectedFiles : null,
          ),
        ),
      );
    } else {
      // Small delay to allow validation state to update before finding the widget
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted && _formKey.currentContext != null) {
          FormScrollUtil.scrollToFirstError(_formKey.currentContext!);
        }
      });
    }
  }

  void _showSuccessBottomSheet(String ticketId) {
    showAppModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder:
          (context) => TicketSuccessBottomSheet(
            ticketId: ticketId,
            onReturnHome: () {
              Navigator.pop(context); // Close bottom sheet
              Navigator.pop(
                context,
                true,
              ); // Return to previous page with result
            },
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return MultiBlocListener(
      listeners: [
        BlocListener<TicketBloc, TicketState>(
          bloc: _ticketBloc,
          listenWhen:
              (context, state) => state is OnError || state is TicketSubmitted,
          listener: (context, state) {
            if (state is OnError) {
              _dialogUtil.showCustomSnackbar(
                content: state.errorMessage,
                context: context,
                isError: true,
              );
            } else if (state is TicketSubmitted) {
              _showSuccessBottomSheet(state.respoEntity.ticketId);
            }
          },
        ),
        BlocListener<TicketBloc, TicketState>(
          bloc: _ticketBloc,
          listenWhen: (previous, current) => current is TicketMasterDataState,
          listener: (context, state) {
            if (state is! TicketMasterDataState) return;
            if (_selectedCategory != null) return;

            final allowedCategories =
                useCategoryDropdown
                    ? state.categories.toList(growable: false)
                    : state.categories
                        .where(_isAllowedCategory)
                        .toList(growable: false);

            if (allowedCategories.isEmpty) return;

            // Default selection: prevents "subjects not available"
            // because issue-types API needs `categoryId`.
            final defaultCategory = allowedCategories.first;
            setState(() {
              _selectedCategory = defaultCategory;
              _categoryController.text = _categoryLabel(defaultCategory);
              _selectedSubject = null;
              _subjectController.clear();
            });
            _ticketBloc.add(OnCategorySelect(category: defaultCategory));
          },
        ),
      ],
      child: CommonAppBar(
        onBackPressed: () => Navigator.pop(context),
        title: l10n.createTicket,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 50),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Ticket Category
                        Text(
                          '${l10n.ticketCategory}*',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColor.kTextSecondaryDark,
                            height: 1.3,
                            fontFamily: 'GeneralSans',
                          ),
                        ),
                        SizedBox(height: 12.h),
                        BlocBuilder<TicketBloc, TicketState>(
                          bloc: _ticketBloc,
                          buildWhen:
                              (previous, current) =>
                                  current is TicketMasterDataState,
                          builder: (context, state) {
                            final masterData =
                                state is TicketMasterDataState
                                    ? state
                                    : const TicketMasterDataState();
                            final categories =
                                useCategoryDropdown
                                    ? masterData.categories.toList()
                                    : masterData.categories
                                        .where(_isAllowedCategory)
                                        .toList();
                            return FormField<TicketCategoryEntity>(
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator:
                                  (value) => Validators.validateRequired(
                                    _selectedCategory?.id,
                                    fieldName: l10n.ticketCategory,
                                  ),
                              builder: (fieldState) {
                                final showCategoryShimmer =
                                    masterData.categoriesLoading &&
                                    categories.isEmpty;

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (showCategoryShimmer)
                                      (useCategoryDropdown
                                          ? const _CategoryDropdownSkeleton()
                                          : Row(
                                            children: [
                                              Expanded(
                                                child: _CategoryRadioSkeleton(),
                                              ),
                                              SizedBox(width: 24.w),
                                              Expanded(
                                                child: _CategoryRadioSkeleton(),
                                              ),
                                            ],
                                          ))
                                    else if (useCategoryDropdown)
                                      InkWell(
                                        onTap: () {
                                          if (categories.isEmpty) {
                                            _dialogUtil.showCustomSnackbar(
                                              content: l10n.noDataFound,
                                              context: context,
                                              isError: true,
                                            );
                                            return;
                                          }
                                          showAppModalBottomSheet<void>(
                                            context: context,
                                            isScrollControlled: true,
                                            useSafeAreaScroll: true,
                                            builder: (ctx) {
                                              return Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                      vertical: 20,
                                                    ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      l10n.selectCategory,
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: const TextStyle(
                                                        fontFamily:
                                                            'GeneralSans',
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        height: 1.4,
                                                        color: Color(
                                                          0xFF0F1121,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(height: 30.h),
                                                    ConstrainedBox(
                                                      constraints:
                                                          const BoxConstraints(
                                                            maxHeight: 400,
                                                          ),
                                                      child: ListView.builder(
                                                        shrinkWrap: true,
                                                        itemCount:
                                                            categories.length,
                                                        itemBuilder: (
                                                          context,
                                                          index,
                                                        ) {
                                                          final category =
                                                              categories[index];
                                                          final isSelected =
                                                              _selectedCategory
                                                                  ?.id ==
                                                              category.id;
                                                          return ListTile(
                                                            leading:
                                                                CommonRadioButton(
                                                                  isSelected:
                                                                      isSelected,
                                                                ),
                                                            title: Text(
                                                              _categoryLabel(
                                                                category,
                                                              ),
                                                              style: const TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Color(
                                                                  0xFF0F1121,
                                                                ),
                                                                fontFamily:
                                                                    'GeneralSans',
                                                              ),
                                                            ),
                                                            onTap: () {
                                                              setState(() {
                                                                _selectedCategory =
                                                                    category;
                                                                _categoryController
                                                                        .text =
                                                                    _categoryLabel(
                                                                      category,
                                                                    );
                                                                _selectedSubject =
                                                                    null;
                                                                _subjectController
                                                                    .clear();
                                                              });
                                                              fieldState
                                                                  .didChange(
                                                                    category,
                                                                  );
                                                              _ticketBloc.add(
                                                                OnCategorySelect(
                                                                  category:
                                                                      category,
                                                                ),
                                                              );
                                                              Navigator.pop(
                                                                ctx,
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _categoryController,
                                          readOnly: true,
                                          enabled: false,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: AppColor.kTextSecondaryDark,
                                            fontFamily: 'GeneralSans',
                                          ),
                                          decoration: InputDecoration(
                                            hintText: l10n.selectCategory,
                                            hintStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: AppColor.kMediumGrey,
                                              fontFamily: 'GeneralSans',
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            suffixIcon: const Icon(
                                              Icons.keyboard_arrow_down,
                                              color: AppColor.kIconDark,
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 14,
                                                ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              borderSide: BorderSide.none,
                                            ),
                                            disabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      )
                                    else
                                      Wrap(
                                        spacing: 28,
                                        runSpacing: 12,
                                        children:
                                            categories
                                                .map(
                                                  (category) => InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        _selectedCategory =
                                                            category;
                                                        _categoryController
                                                                .text =
                                                            _categoryLabel(
                                                              category,
                                                            );
                                                        _selectedSubject = null;
                                                        _subjectController
                                                            .clear();
                                                      });
                                                      fieldState.didChange(
                                                        category,
                                                      );
                                                      _ticketBloc.add(
                                                        OnCategorySelect(
                                                          category: category,
                                                        ),
                                                      );
                                                    },
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        SizedBox(
                                                          width: 20.w,
                                                          height: 20.h,
                                                          child: Radio<
                                                            TicketCategoryEntity
                                                          >(
                                                            value: category,
                                                            groupValue:
                                                                _selectedCategory,
                                                            onChanged: (value) {
                                                              if (value ==
                                                                  null) {
                                                                return;
                                                              }
                                                              setState(() {
                                                                _selectedCategory =
                                                                    value;
                                                                _categoryController
                                                                        .text =
                                                                    _categoryLabel(
                                                                      value,
                                                                    );
                                                                _selectedSubject =
                                                                    null;
                                                                _subjectController
                                                                    .clear();
                                                              });
                                                              fieldState
                                                                  .didChange(
                                                                    value,
                                                                  );
                                                              _ticketBloc.add(
                                                                OnCategorySelect(
                                                                  category:
                                                                      value,
                                                                ),
                                                              );
                                                            },
                                                            activeColor:
                                                                AppColor
                                                                    .kSecondaryColor,
                                                            fillColor: WidgetStateProperty.resolveWith(
                                                              (states) =>
                                                                  states.contains(
                                                                        WidgetState
                                                                            .selected,
                                                                      )
                                                                      ? AppColor
                                                                          .kSecondaryColor
                                                                      : const Color(
                                                                        0xFF77787F,
                                                                      ),
                                                            ),
                                                            materialTapTargetSize:
                                                                MaterialTapTargetSize
                                                                    .shrinkWrap,
                                                            visualDensity:
                                                                VisualDensity
                                                                    .compact,
                                                          ),
                                                        ),
                                                        SizedBox(width: 10.w),
                                                        Text(
                                                          _categoryLabel(
                                                            category,
                                                          ),
                                                          style: const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            height: 1.6,
                                                            color: Color(
                                                              0xFF43444A,
                                                            ),
                                                            fontFamily:
                                                                'GeneralSans',
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                      ),
                                    if (fieldState.hasError)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8,
                                          left: 12,
                                        ),
                                        child: Text(
                                          fieldState.errorText!,
                                          style: const TextStyle(
                                            color: AppColor.kErrorRed,
                                            fontSize: 12,
                                            fontFamily: 'GeneralSans',
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                        SizedBox(height: 24.h),

                        // Select Subject Field
                        Text(
                          '${l10n.selectSubjectKey}*',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColor.kTextSecondaryDark,
                            height: 1.3,
                            fontFamily: 'GeneralSans',
                          ),
                        ),
                        SizedBox(height: 12.h),
                        BlocBuilder<TicketBloc, TicketState>(
                          bloc: _ticketBloc,
                          buildWhen: (previous, current) {
                            if (current is! TicketMasterDataState) {
                              return false;
                            }
                            if (previous is! TicketMasterDataState) {
                              return true;
                            }
                            return previous.selectedSubject !=
                                current.selectedSubject;
                          },
                          builder: (context, state) {
                            return TextFormField(
                              controller: _subjectController,
                              readOnly: true,
                              onTap: _showSubjectPicker,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator:
                                  (v) => Validators.validateRequired(
                                    v,
                                    fieldName: l10n.selectSubject,
                                  ),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColor.kTextSecondaryDark,
                                fontFamily: 'GeneralSans',
                              ),
                              decoration: InputDecoration(
                                hintText: l10n.selectSubject,
                                hintStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColor.kMediumGrey,
                                  fontFamily: 'GeneralSans',
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColor.kIconDark,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 1,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        // RailWire has no resolution time (the old app
                        // showed none), so it skips this box.
                        if (!ApiUrls.isRailwire &&
                            _selectedSubject != null &&
                            _selectedSubject!.name.toLowerCase() !=
                                'others') ...[
                          SizedBox(height: 16.h),
                          // Resolved In Container
                          Container(
                            height: 52.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: CustomPaint(
                              painter: DashedBorderPainter(
                                color: AppColor.kSecondaryColor,
                                strokeWidth: 1.0,
                                dashWidth: 4.0,
                                dashSpace: 4.0,
                                borderRadius: 12.0,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    _selectedSubject?.escalationTime ?? '',
                                    style: TextStyle(
                                      color: AppColor.kSecondaryColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.6,
                                      fontFamily: 'GeneralSans',
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                        // GST and PAN Updation (Request) only. Removed from
                        // the tree for other subjects, which also clears it.
                        if (_isGstPanUpdation) ...[
                          SizedBox(height: 24.h),
                          GstPanDetailsSection(key: _gstPanSectionKey),
                        ],
                        // RailWire's PHP APIs have no ticket priorities.
                        if (CreateTicketPage.showPriority &&
                            !ApiUrls.isRailwire) ...[
                          SizedBox(height: 24.h),
                          Text(
                            '${l10n.selectPriorityKey}*',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColor.kTextSecondaryDark,
                              height: 1.3,
                              fontFamily: 'GeneralSans',
                            ),
                          ),
                          SizedBox(height: 12.h),
                          TextFormField(
                            controller: _priorityController,
                            readOnly: true,
                            onTap: _showPriorityPicker,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator:
                                (v) => Validators.validateRequired(
                                  v,
                                  fieldName: l10n.priority,
                                ),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColor.kTextSecondaryDark,
                              fontFamily: 'GeneralSans',
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.selectPriorityKey,
                              hintStyle: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColor.kMediumGrey,
                                fontFamily: 'GeneralSans',
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: AppColor.kIconDark,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: 24.h),

                        /*
                        // Select Subscriber Field
                        Text(
                          '${l10n.selectSubscriber}*',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColor.kTextSecondaryDark,
                            height: 1.3,
                            fontFamily: 'GeneralSans',
                          ),
                        ),
                        const SizedBox(height: 12.h),
                        TextFormField(
                          controller: _subscriberController,
                          readOnly: true,
                          onTap: _showSubscriberPicker,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (v) => Validators.validateRequired(
                            v,
                            fieldName: l10n.selectSubscriber,
                          ),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColor.kTextSecondaryDark,
                            fontFamily: 'GeneralSans',
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.selectSubscriber,
                            hintStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColor.kMediumGrey,
                              fontFamily: 'GeneralSans',
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColor.kIconDark,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24.h),
*/

                        // Remarks Field (error text below field — same pattern as attachments)
                        FormField<String>(
                          key: _remarksFormFieldKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          initialValue: _descriptionController.text,
                          validator: (_) {
                            final v = _descriptionController.text;
                            if (_selectedSubject != null &&
                                _selectedSubject!.name.toLowerCase() ==
                                    'others') {
                              return Validators.validateRequired(
                                v,
                                fieldName: l10n.remarks,
                              );
                            }
                            if (v.trim().isEmpty) {
                              return null;
                            }
                            return Validators.validateMaxLength(
                              v,
                              _kTicketRemarksMaxLength,
                              fieldName: l10n.remarks,
                            );
                          },
                          builder: (fieldState) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.remarks,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.kTextSecondaryDark,
                                    height: 1.3,
                                    fontFamily: 'GeneralSans',
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border:
                                        fieldState.hasError
                                            ? Border.all(
                                              color: AppColor.kErrorRed,
                                              width: 1,
                                            )
                                            : null,
                                  ),
                                  child: TextField(
                                    controller: _descriptionController,
                                    maxLines: 5,
                                    minLines: 5,
                                    maxLength: _kTicketRemarksMaxLength,
                                    textAlignVertical: TextAlignVertical.top,
                                    onChanged:
                                        (_) => fieldState.didChange(
                                          _descriptionController.text,
                                        ),
                                    decoration: InputDecoration(
                                      hintText: l10n.remarks,
                                      hintStyle: const TextStyle(
                                        color:
                                            AppColor.kTextFiledPlaceholderColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.6,
                                        fontFamily: 'GeneralSans',
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide.none,
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 15,
                                          ),
                                      counterText: '',
                                    ),
                                    style: const TextStyle(
                                      color: AppColor.kNearBlack,
                                      fontSize: 14,
                                      height: 1.6,
                                      fontFamily: 'GeneralSans',
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                if (fieldState.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 8,
                                      left: 12,
                                    ),
                                    child: Text(
                                      fieldState.errorText!,
                                      style: const TextStyle(
                                        color: AppColor.kErrorRed,
                                        fontSize: 12,
                                        fontFamily: 'GeneralSans',
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        SizedBox(height: 24.h),

                        // Upload Attachment Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FormField<List<PlatformFile>>(
                              builder: (state) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    AttachmentUploadField(
                                      label: l10n.attachments,
                                      onTap: _pickFile,
                                      railwireSupported: true,
                                    ),
                                    if (state.hasError)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8,
                                          left: 12,
                                        ),
                                        child: Text(
                                          state.errorText!,
                                          style: const TextStyle(
                                            color: AppColor.kErrorRed,
                                            fontSize: 12,
                                            fontFamily: 'GeneralSans',
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                            // Attached File List
                            SizedBox(height: 12.h),
                            BlocBuilder<TicketBloc, TicketState>(
                              bloc: _ticketBloc,
                              buildWhen: (previous, current) {
                                if (current is! TicketMasterDataState) {
                                  return false;
                                }
                                if (previous is! TicketMasterDataState) {
                                  return true;
                                }
                                return previous.fileUiEpoch !=
                                    current.fileUiEpoch;
                              },
                              builder: (context, state) {
                                return AttachmentListWidget(
                                  selectedFiles: _selectedFiles,
                                  onViewFile: _viewFile,
                                  onDeleteFile: (file) {
                                    setState(() {
                                      _selectedFiles.remove(file);
                                      _ticketBloc.add(const OnFileSelect());
                                      _formKey.currentState?.validate();
                                    });
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),

                        // File Format Instructions
                        Text(
                          ApiUrls.isRailwire
                              ? l10n.railwireTicketImageInstructions
                              : l10n.ticketFileInstructions,
                          style: const TextStyle(
                            color: AppColor.kTextFiledPlaceholderColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.67,
                            fontFamily: 'GeneralSans',
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ),

              // Submit Button (Fixed at bottom)
              Container(
                padding: const EdgeInsets.all(20),
                child: BlocBuilder<TicketBloc, TicketState>(
                  bloc: _ticketBloc,
                  buildWhen:
                      (previous, current) =>
                          current is TicketSubmitting ||
                          current is TicketSubmitted ||
                          current is OnError,
                  builder: (context, state) {
                    return PrimaryButton(
                      isLoading: state is TicketSubmitting,
                      label: l10n.submit,
                      borderRadius: 10,
                      height: 52.h,
                      onClicked: _submitTicket,
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        fontFamily: 'GeneralSans',
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryRadioSkeleton extends StatelessWidget {
  const _CategoryRadioSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class _CategoryDropdownSkeleton extends StatelessWidget {
  const _CategoryDropdownSkeleton();

  @override
  Widget build(BuildContext context) {
    // Reuse existing skeleton to avoid dead code + keep style consistent.
    return const Row(children: [Expanded(child: _CategoryRadioSkeleton())]);
  }
}
