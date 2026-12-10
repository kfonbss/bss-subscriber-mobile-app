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
import 'package:kfon_subscriber/features/auth/presentation/components/selected_tenant_card.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/shared/widgets/no_data_found.dart';
import 'package:kfon_subscriber/shared/widgets/retry_widget.dart';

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

/// RailWire's circle (state) picker on the login screen: the selected-circle
/// card, which opens a searchable list floating just below it. Tapping a
/// circle saves and applies it ([applyCircle]) and calls [onChanged];
/// tapping outside closes the list.
class CircleDropdown extends StatefulWidget {
  final String circleName;
  final ValueChanged<TenantEntity> onChanged;

  const CircleDropdown({
    super.key,
    required this.circleName,
    required this.onChanged,
  });

  @override
  State<CircleDropdown> createState() => _CircleDropdownState();
}

class _CircleDropdownState extends State<CircleDropdown> {
  final _portal = OverlayPortalController();
  final _link = LayerLink();
  final _cardKey = GlobalKey();
  final _searchController = TextEditingController();
  TenantBloc? _bloc;

  static const _gap = 8.0;
  static const _headerColor = Color(0xFFF3F2FA);
  static const _selectedColor = Color(0xFFEDEDF7);

  @override
  void dispose() {
    _searchController.dispose();
    _bloc?.close();
    super.dispose();
  }

  void _toggle() => _portal.isShowing ? _close() : _open();

  void _open() {
    FocusScope.of(context).unfocus();
    // Fresh list each time, with the saved circle pre-selected.
    _bloc?.close();
    _searchController.clear();
    _bloc = TenantBloc(sl<TenantRepository>())..add(const LoadTenants());
    setState(_portal.show);
  }

  void _close() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (mounted) setState(_portal.hide);
  }

  Future<void> _select(TenantEntity tenant) async {
    _close();
    await applyCircle(tenant);
    if (mounted) widget.onChanged(tenant);
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: _buildOverlay,
        child: SelectedTenantCard(
          key: _cardKey,
          circleName: widget.circleName,
          isOpen: _portal.isShowing,
          onEdit: _toggle,
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
    final box = _cardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return const SizedBox.shrink();
    final media = MediaQuery.of(context);
    final cardBottom = box.localToGlobal(Offset(0, box.size.height)).dy;
    // Stay above the keyboard and the bottom of the screen.
    final available =
        media.size.height -
        media.viewInsets.bottom -
        media.padding.bottom -
        cardBottom -
        _gap -
        16;
    final maxHeight = available.clamp(120.0, 384.h);

    return Stack(
      children: [
        // Tap outside closes the list.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _close,
          ),
        ),
        CompositedTransformFollower(
          link: _link,
          showWhenUnlinked: false,
          offset: Offset(0, box.size.height + _gap),
          child: SizedBox(
            width: box.size.width,
            height: maxHeight,
            child: BlocProvider.value(value: _bloc!, child: _buildPanel()),
          ),
        ),
      ],
    );
  }

  Widget _buildPanel() {
    return Material(
      color: Colors.white,
      elevation: 8,
      shadowColor: const Color(0x33000000),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: _headerColor,
            padding: EdgeInsets.all(8.w),
            child: _buildSearch(),
          ),
          Divider(height: 1, thickness: 1, color: AppColor.kShimmerBase),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    final textStyle = TextStyle(
      fontSize: 15.sp,
      color: Colors.black87,
      fontFamily: 'GeneralSans',
    );
    return Container(
      height: 40.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFBDBDBD)),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: const Color(0xFF616161), size: 20.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (q) => _bloc?.add(SearchTenants(query: q)),
              style: textStyle,
              cursorColor: AppColor.kPrimaryColor,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: context.bssSubL10n.searchStateOrCircle,
                hintStyle: textStyle.copyWith(color: AppColor.kSilverGrey),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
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
              onRetry: () => _bloc?.add(const LoadTenants()),
            ),
          );
        }
        if (state.filteredTenants.isEmpty) {
          return Center(
            child: NoDataFound(errorMessage: context.bssSubL10n.noStatesFound),
          );
        }
        final tenants = state.filteredTenants;
        return ListView.separated(
          padding: EdgeInsets.zero,
          itemCount: tenants.length,
          separatorBuilder:
              (_, _) => Divider(
                height: 1,
                thickness: 1,
                color: AppColor.kLightBorderGrey,
              ),
          itemBuilder: (context, i) {
            final tenant = tenants[i];
            // The saved circle, pre-selected by TenantBloc.
            final isSelected = state.selectedTenant?.id == tenant.id;
            return Material(
              color: isSelected ? _selectedColor : Colors.white,
              child: InkWell(
                onTap: () => _select(tenant),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 9.h,
                  ),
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
                                    ? const Color(0xFF0F1121)
                                    : const Color(0xFF333333),
                            fontFamily: 'GeneralSans',
                            height: 20.h / 15,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.check,
                          color: const Color(0xFF0F1121),
                          size: 18.sp,
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
