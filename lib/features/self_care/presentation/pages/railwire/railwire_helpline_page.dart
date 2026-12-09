import 'package:flutter/material.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/constant/mis_constant.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/railwire_help_contacts.dart';
import 'package:url_launcher/url_launcher.dart';

/// RailWire Self Care → Toll free helpline: the old app's "About us" page
/// (logo, app name, website, privacy policy and the toll-free call button).
class RailwireHelplinePage extends StatelessWidget {
  const RailwireHelplinePage({super.key});

  static const _logo = 'assets/images/railwire_logo.png';
  static const _website = 'https://www.railwire.co.in';
  static const _websiteDisplay = 'www.railwire.co.in';

  static Future<void> _open(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return CommonAppBar(
      title: l10n.railwireAboutUs,
      onBackPressed: () => Navigator.pop(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 32.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 8.h),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12)),
                border: Border.fromBorderSide(
                  BorderSide(color: AppColor.kinputFiledLightBorder),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: Image.asset(_logo, height: 56.h)),
                  SizedBox(height: 20.h),
                  _InfoRow(
                    label: l10n.railwireAppNameLabel,
                    value: l10n.railwireAppNameValue,
                  ),
                  _InfoRow(
                    label: l10n.railwireWebsiteLabel,
                    value: _websiteDisplay,
                    onTap: () => _open(_website),
                  ),
                  _InfoRow(
                    label: l10n.privacyPolicy,
                    value: l10n.railwireViewTermsAndPrivacy,
                    onTap: () => _open(MisConstant.kRailwirePrivacyPolicy),
                    showDivider: false,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            PrimaryButton(
              label:
                  '${l10n.railwireTollFreeHelpline} · '
                  '${RailwireContacts.tollFreeDisplay}',
              isLoading: false,
              borderRadius: 10,
              height: 52.h,
              icon: const Icon(Icons.call_outlined, color: Colors.white),
              iconAlignment: IconAlignment.start,
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.3,
                fontFamily: 'GeneralSans',
              ),
              onClicked: () => RailwireContacts.call(RailwireContacts.tollFree),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Label" on the left and the value on the right; a tappable value is
/// underlined in the brand colour.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.onTap,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final valueStyle = TextStyle(
      fontFamily: 'GeneralSans',
      fontSize: 13.sp,
      fontWeight: onTap == null ? FontWeight.w500 : FontWeight.w600,
      color:
          onTap == null ? AppColor.kTextSecondaryDark : AppColor.kPrimaryColor,
      decoration: onTap == null ? null : TextDecoration.underline,
      decorationColor: AppColor.kPrimaryColor,
      height: 1.4,
    );
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          border:
              showDivider
                  ? const Border(
                    bottom: BorderSide(color: AppColor.kinputFiledLightBorder),
                  )
                  : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'GeneralSans',
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: AppColor.kDarkBlue,
                height: 1.4,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(value, textAlign: TextAlign.end, style: valueStyle),
            ),
          ],
        ),
      ),
    );
  }
}
