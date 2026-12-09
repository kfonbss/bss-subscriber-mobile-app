import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/auth/domain/entity/tenant_entity.dart';
import 'package:kfon_subscriber/features/auth/domain/repository/tenant_repository.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/tenant_bloc.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/tenant_event.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/tenant_state.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/shared/widgets/common_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/common_text_field.dart';
import 'package:kfon_subscriber/shared/widgets/no_data_found.dart';
import 'package:kfon_subscriber/shared/widgets/retry_widget.dart';

/// RailWire's circle (state) picker on the login screen. Returns the chosen
/// circle, already saved and applied with [applyCircle], or null when the
/// sheet is dismissed.
Future<TenantEntity?> showCirclePickerSheet(BuildContext context) async {
  final tenant = await showAppModalBottomSheet<TenantEntity>(
    context: context,
    useSafeAreaScroll: false,
    backgroundColor: Colors.white,
    topRadius: 20,
    builder: (_) => const _CirclePickerSheet(),
  );
  if (tenant != null) await applyCircle(tenant);
  return tenant;
}

/// Saves [tenant] as the selected circle. Lakshadweep <-> any other circle
/// switches between the Java and PHP APIs ([ApiUrls.isRailwire]), so the
/// service locator is rebuilt for the next request.
Future<void> applyCircle(TenantEntity tenant) async {
  final wasRailwire = ApiUrls.isRailwire;
  await PreferenceUtils.setTenant(
    tenant.code,
    tenant.name,
    appUrl: tenant.appUrl,
  );
  AppBrand.setTenant(tenant.code, tenantName: tenant.name);
  if (ApiUrls.isRailwire != wasRailwire) await resetServiceLocator();
}

class _CirclePickerSheet extends StatefulWidget {
  const _CirclePickerSheet();

  @override
  State<_CirclePickerSheet> createState() => _CirclePickerSheetState();
}

class _CirclePickerSheetState extends State<_CirclePickerSheet> {
  late final TenantBloc _bloc;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = TenantBloc(sl<TenantRepository>())..add(const LoadTenants());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.75,
      child: BlocProvider.value(
        value: _bloc,
        child: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.chooseYourCircle,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0F1121),
                  fontFamily: 'GeneralSans',
                ),
              ),
              SizedBox(height: 16.h),
              _buildSearch(context),
              SizedBox(height: 12.h),
              Expanded(child: _buildList(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearch(BuildContext context) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.kShimmerBase),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: AppColor.kPrimaryColor, size: 20.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: CommonTextField(
              hintText: context.bssSubL10n.searchState,
              textEditingController: _searchController,
              onTextChanged: (q) => _bloc.add(SearchTenants(query: q)),
              fillColor: Colors.transparent,
              isDense: true,
              contentPadding: EdgeInsets.zero,
              hintStyle: TextStyle(
                fontSize: 14.sp,
                color: AppColor.kSilverGrey,
                fontFamily: 'GeneralSans',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    return BlocBuilder<TenantBloc, TenantState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(color: AppColor.kPrimaryColor),
          );
        }
        if (state.hasError) {
          return Center(
            child: RetryWidget(
              errorMessage:
                  state.errorMessage ?? context.bssSubL10n.somethingWentWrong,
              onRetry: () => _bloc.add(const LoadTenants()),
            ),
          );
        }
        if (state.filteredTenants.isEmpty) {
          return Center(
            child: NoDataFound(errorMessage: context.bssSubL10n.noStatesFound),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.only(bottom: 24.h),
          itemCount: state.filteredTenants.length,
          separatorBuilder:
              (_, _) => Divider(height: 1.h, color: AppColor.kLightBorderGrey),
          itemBuilder: (context, i) {
            final tenant = state.filteredTenants[i];
            // The saved circle, pre-selected by TenantBloc.
            final isSelected = state.selectedTenant?.id == tenant.id;
            return InkWell(
              onTap: () => Navigator.pop(context, tenant),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 4.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        tenant.name,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color:
                              isSelected
                                  ? AppColor.kPrimaryColor
                                  : Colors.black87,
                          fontFamily: 'GeneralSans',
                        ),
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check_circle,
                        color: AppColor.kPrimaryColor,
                        size: 20.sp,
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
