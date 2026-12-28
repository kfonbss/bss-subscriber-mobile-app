import 'package:flutter/material.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/gateway_service_charges.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/railwire_help_contacts.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';

/// Shows the service charges and taxes of the gateway named [gatewayName].
Future<void> showGatewayChargesSheet(
  BuildContext context, {
  required String gatewayName,
  required List<GatewayServiceCharge> charges,
}) => showAppModalBottomSheet<void>(
  context: context,
  backgroundColor: Colors.white,
  topRadius: 24,
  // The sheet scrolls its rows itself, so Close stays on screen.
  useSafeAreaScroll: false,
  builder:
      (_) => _GatewayChargesSheet(gatewayName: gatewayName, charges: charges),
);

class _GatewayChargesSheet extends StatelessWidget {
  const _GatewayChargesSheet({
    required this.gatewayName,
    required this.charges,
  });

  final String gatewayName;
  final List<GatewayServiceCharge> charges;

  static TextStyle _style(
    double size,
    FontWeight weight,
    Color color, {
    double height = 1.4,
  }) => TextStyle(
    fontFamily: 'GeneralSans',
    fontSize: size.sp,
    fontWeight: weight,
    color: color,
    height: height,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(context),
                SizedBox(height: 20.h),
                Text(
                  l10n.paymentGateway,
                  style: _style(12, FontWeight.w500, AppColor.kSlate600),
                ),
                SizedBox(height: 2.h),
                Text(
                  gatewayName,
                  style: _style(16, FontWeight.w600, AppColor.kSlate900),
                ),
                SizedBox(height: 16.h),
                _row(
                  Text(
                    l10n.paymentMode.toUpperCase(),
                    style: _style(12, FontWeight.w600, AppColor.kSlate600),
                  ),
                  Text(
                    l10n.serviceChargeApplicable,
                    textAlign: TextAlign.end,
                    style: _style(12, FontWeight.w600, AppColor.kSlate600),
                  ),
                ),
                for (final charge in charges)
                  _row(
                    Text(
                      charge.paymentMode,
                      style: _style(13, FontWeight.w500, AppColor.kSlate600),
                    ),
                    Text(
                      charge.charge.isEmpty ? '-' : charge.charge,
                      textAlign: TextAlign.end,
                      style: _style(13, FontWeight.w600, AppColor.kSlate900),
                    ),
                  ),
                SizedBox(height: 20.h),
                _notice(context),
              ],
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColor.kDividerGrey)),
          ),
          child: SecondaryButton(
            label: l10n.closeDetails,
            borderRadius: 10,
            width: double.infinity,
            height: 48.h,
            backgroundColor: Colors.white,
            borderColor: AppColor.kPrimaryColor,
            foregroundColor: AppColor.kPrimaryColor,
            textStyle: _style(14, FontWeight.w600, AppColor.kPrimaryColor),
            onClicked: () => Navigator.pop(context),
          ),
        ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 4.w, 12.h),
      decoration: BoxDecoration(
        color: AppColor.kPrimaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.transactionStatutorySchedule,
                  style: _style(11, FontWeight.w600, AppColor.kWhite80),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.serviceChargesAndTaxes,
                  style: _style(17, FontWeight.w600, Colors.white),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.close,
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _row(Widget label, Widget value) => Container(
    padding: EdgeInsets.symmetric(vertical: 10.h),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColor.kDividerGrey)),
    ),
    child: Row(
      children: [
        Expanded(child: label),
        SizedBox(width: 16.w),
        Expanded(child: value),
      ],
    ),
  );

  Widget _notice(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColor.kCreamYellowBg,
        border: Border.all(color: AppColor.kPeachBorder),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.statutoryNoticeTitle,
            style: _style(13, FontWeight.w600, AppColor.kSlate900),
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.statutoryNoticeText,
            style: _style(13, FontWeight.w500, AppColor.kAmberBrown),
          ),
          // KFON has no helpline of its own in the app yet.
          if (AppBrand.isRailWire) ...[
            SizedBox(height: 8.h),
            Text(
              l10n.helplineNumber(RailwireContacts.tollFreeDisplay),
              style: _style(13, FontWeight.w600, AppColor.kSlate900),
            ),
          ],
        ],
      ),
    );
  }
}
