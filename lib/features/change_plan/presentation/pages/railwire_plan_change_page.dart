import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/core/util/extensions.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/railwire_plan_change_preview_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/railwire_plan_change_repository.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/change_plan_repository.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/discount_bloc.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/railwire_plan_change_cubit.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/recharge_page.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_bloc.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_event.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/retry_widget.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/list_shimmers.dart';

/// RailWire only (`ApiUrls.isRailwire`): confirms a plan change the way the
/// old RailWire app's "Upgrade Details" screen does. `verifyplanchange` shows
/// what the change does to the balance and validity, and once the subscriber
/// agrees, `applyplan_subscirber` applies it. There's no gateway: RailWire
/// settles the change against the balance. KFON keeps using RechargePage.
class RailwirePlanChangePage extends StatelessWidget {
  final PackageInfoEntity package;

  const RailwirePlanChangePage({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => RailwirePlanChangeCubit(
            repository: sl<RailwirePlanChangeRepository>(),
            packageId: package.id,
          )..load(),
      child: _RailwirePlanChangeView(package: package),
    );
  }
}

class _RailwirePlanChangeView extends StatelessWidget {
  final PackageInfoEntity package;

  const _RailwirePlanChangeView({required this.package});

  static final _currency = rupeeFormat;

  static const _cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(Radius.circular(16)),
    border: Border.fromBorderSide(BorderSide(color: AppColor.kCardBorderBeige)),
    boxShadow: [
      BoxShadow(color: AppColor.kBlack2, blurRadius: 3, offset: Offset(0, 1)),
      BoxShadow(color: AppColor.kBlack3, blurRadius: 10, offset: Offset(0, 2)),
    ],
  );

  static TextStyle _textStyle(
    double size,
    FontWeight weight,
    Color color, {
    double height = 1.3,
  }) => TextStyle(
    fontFamily: 'GeneralSans',
    fontSize: size.sp,
    fontWeight: weight,
    color: color,
    height: height,
  );

  void _onStateChanged(BuildContext context, RailwirePlanChangeState state) {
    final l10n = context.bssSubL10n;
    if (state.status == RailwirePlanChangeStatus.applied) {
      // loadPackage: true also reloads the plan list, which depends on the
      // (now changed) current package.
      context.read<HomeBloc>().add(const GetHomeData(loadPackage: true));
      DialogUtil().showCustomSnackbar(
        context: context,
        content:
            state.message.isNotEmpty
                ? state.message
                : l10n.planChangedSuccessfully,
        backgroundColor: AppColor.kTicketClosedGreen,
      );
      // As the old app: back to Home once the plan is changed, and on to
      // Recharge when the plan had expired, as the new one isn't paid yet.
      final navigator = Navigator.of(context)
        ..popUntil((route) => route.isFirst);
      if (state.preview?.isExpired ?? false) {
        navigator.push(
          MaterialPageRoute<void>(
            builder:
                (_) => BlocProvider(
                  create:
                      (_) =>
                          DiscountBloc(repository: sl<ChangePlanRepository>()),
                  child: RechargePage(package: package, isChangePlan: false),
                ),
          ),
        );
      }
    } else if (state.status == RailwirePlanChangeStatus.applyFailed) {
      DialogUtil().showCustomSnackbar(
        context: context,
        content:
            state.message.isNotEmpty ? state.message : l10n.somethingWentWrong,
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return BlocConsumer<RailwirePlanChangeCubit, RailwirePlanChangeState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        return CommonAppBar(
          title: l10n.planChangeDetails,
          scaffoldColor: AppColor.kMainBackgroundColor,
          onBackPressed: () => Navigator.of(context).pop(),
          body: switch (state.status) {
            RailwirePlanChangeStatus.loading => ListShimmer(
              padding: const EdgeInsets.all(16),
              itemHeight: 120,
              itemCount: 3,
              separatorHeight: 20,
            ),
            RailwirePlanChangeStatus.loadFailed => RetryWidget(
              errorMessage:
                  state.message.isNotEmpty
                      ? state.message
                      : l10n.somethingWentWrong,
              onRetry: () => context.read<RailwirePlanChangeCubit>().load(),
            ),
            _ => _buildContent(context, state),
          },
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, RailwirePlanChangeState state) {
    final l10n = context.bssSubL10n;
    final preview = state.preview!;
    final cubit = context.read<RailwirePlanChangeCubit>();
    // An empty response (e.g. an expired plan) would leave an empty card.
    final hasDetails =
        preview.message.isNotEmpty || _detailRows(context, preview).isNotEmpty;
    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
      children: [
        _buildPlanCard(context),
        if (hasDetails) ...[
          SizedBox(height: 20.h),
          _buildDetailsCard(context, preview),
        ],
        if (preview.isExpired) ...[
          SizedBox(height: 20.h),
          _buildExpiredNote(context),
        ],
        SizedBox(height: 24.h),
        _buildAgreeCheckbox(
          // As the old app: validity only changes on an active plan.
          label:
              preview.isExpired
                  ? l10n.agreeToPlanChangeOnly
                  : l10n.agreeToPlanChange,
          agreed: state.agreed,
          onTap:
              state.status == RailwirePlanChangeStatus.applying
                  ? null
                  : cubit.toggleAgreed,
        ),
        SizedBox(height: 24.h),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(
            label: l10n.confirmPlanChange,
            isLoading: state.status == RailwirePlanChangeStatus.applying,
            onClicked: state.canConfirm ? cubit.confirm : null,
          ),
        ),
        // Keeps the button clear of the system navigation bar.
        SizedBox(height: 16.h + MediaQuery.of(context).padding.bottom),
      ],
    );
  }

  /// The label/value rows `verifyplanchange` gives. For an expired plan
  /// RailWire sends none of them.
  List<(String, String)> _detailRows(
    BuildContext context,
    RailwirePlanChangePreviewEntity preview,
  ) {
    final l10n = context.bssSubL10n;
    return [
      if (preview.currentBalance != null)
        (l10n.currentBalance, _currency.format(preview.currentBalance)),
      if (preview.advanceBalance != null)
        (l10n.advanceBalance, _currency.format(preview.advanceBalance)),
      if (preview.currentValidity.isNotEmpty)
        (l10n.currentValidity, preview.currentValidity),
      if (preview.newValidity.isNotEmpty)
        (l10n.newValidity, preview.newValidity),
    ];
  }

  /// Expired plan: the change only switches the package, so the subscriber
  /// is told Recharge follows (as the old app opens it afterwards).
  Widget _buildExpiredNote(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.kPrimaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 18.sp,
            color: AppColor.kPrimaryColor,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              context.bssSubL10n.planChangeExpiredNote,
              style: _textStyle(12, FontWeight.w500, AppColor.kSlate700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.newPlan,
            style: _textStyle(12, FontWeight.w500, AppColor.kHintGrey),
          ),
          SizedBox(height: 6.h),
          Text(
            package.packageName,
            style: _textStyle(16, FontWeight.w600, AppColor.kTextSecondaryDark),
          ),
          if (package.renewalFee > 0) ...[
            SizedBox(height: 4.h),
            Text(
              _currency.format(package.renewalFee),
              style: _textStyle(14, FontWeight.w600, AppColor.kPrimaryColor),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailsCard(
    BuildContext context,
    RailwirePlanChangePreviewEntity preview,
  ) {
    final rows = _detailRows(context, preview);
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (preview.message.isNotEmpty) ...[
            Text(
              preview.message,
              style: _textStyle(13, FontWeight.w500, AppColor.kPrimaryColor),
            ),
            if (rows.isNotEmpty) SizedBox(height: 12.h),
          ],
          for (final (index, (label, value)) in rows.indexed) ...[
            if (index > 0) SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: _textStyle(12, FontWeight.w500, AppColor.kHintGrey),
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  value,
                  style: _textStyle(
                    13,
                    FontWeight.w600,
                    AppColor.kTextSecondaryDark,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAgreeCheckbox({
    required String label,
    required bool agreed,
    required VoidCallback? onTap,
  }) {
    final primary = AppColor.kPrimaryColor;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: EdgeInsets.fromLTRB(3.w, 3.h, 0, 3.h),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 18.w,
              height: 18.w,
              decoration: BoxDecoration(
                color: agreed ? primary : Colors.white,
                border: Border.all(
                  color: agreed ? primary : AppColor.kSlate300,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child:
                  agreed
                      ? Icon(Icons.check, size: 16.sp, color: Colors.white)
                      : null,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                label,
                style: _textStyle(12, FontWeight.w500, AppColor.kSlate700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
