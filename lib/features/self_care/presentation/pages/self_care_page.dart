import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/railwire_new_api.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/data_usage/presentation/pages/restart_modem_page.dart';
import 'package:kfon_subscriber/features/pages/main_page.dart';
import 'package:kfon_subscriber/features/profile/presentation/pages/security_settings_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/connected_devices_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/railwire/railwire_helpline_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/railwire/railwire_reset_router_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/railwire/railwire_sessions_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/speed_test_page.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/core/constant/app_assets.dart';

class SelfCarePage extends StatelessWidget {
  const SelfCarePage({super.key});

  // black @ 70% opacity

  // Sizer ratios are fixed after MaterialApp.builder — compute once.
  // Using static final (not const) because fontSize uses Sizer extension (.sp).

  /// RailWire: the old app's three Self Care rows.
  Widget _buildRailwire(BuildContext context) {
    final l10n = context.bssSubL10n;
    void open(Widget page) => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => page),
    );
    return CommonAppBar(
      title: l10n.railwireSelfCareTitle,
      onBackPressed: () => MainPage.openTab(context, MainPage.homeTab),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: Column(
          children: [
            _SelfCareCard(
              heading: l10n.railwireResetRouter,
              icon: AppAssets.serviceMyRouter,
              onTap: () => open(const RailwireResetRouterPage()),
            ),
            _SelfCareCard(
              heading: l10n.railwireClearSession,
              icon: AppAssets.networkHealth,
              onTap: () => open(const RailwireSessionsPage()),
            ),
            _SelfCareCard(
              heading: l10n.railwireTollFreeHelpline,
              icon: AppAssets.helpdesk,
              onTap: () => open(const RailwireHelplinePage()),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (ApiUrls.isRailwire) return _buildRailwire(context);
    final l10n = context.bssSubL10n;

    return CommonAppBar(
      title: l10n.selfCareTools,
      // Self Care is a bottom-nav tab, so "back" switches to the Home tab.
      onBackPressed: () => MainPage.openTab(context, MainPage.homeTab),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20,
          top: 0,
          bottom: 20,
        ),
        child: Column(
          children: [
            _SelfCareCard(
              heading: l10n.restartModemRefreshConnection,
              icon: AppAssets.restartModem,
              onTap:
                  () =>
                      RailwireNewApi.blocked(context)
                          ? null
                          : Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => const RestartModemPage(),
                            ),
                          ),
            ),
            _SelfCareCard(
              heading: l10n.networkHealthCheck,
              subHeading: l10n.pingSpeedTest,
              icon: AppAssets.networkHealth,
              onTap:
                  () =>
                      RailwireNewApi.blocked(context)
                          ? null
                          : Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => const SpeedTestPage(),
                            ),
                          ),
            ),
            _SelfCareCard(
              heading: l10n.deviceManagement,
              subHeading: l10n.manageYourConnectedDevices,
              icon: AppAssets.deviceManagement,
              onTap:
                  () =>
                      RailwireNewApi.blocked(context)
                          ? null
                          : Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder:
                                  (context) => const ConnectedDevicesPage(),
                            ),
                          ),
            ),
            _SelfCareCard(
              heading: l10n.changeSsidWifiPassword,
              icon: AppAssets.changeSsid,
              onTap:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder:
                          (context) => SecuritySettingsPage(
                            types: [
                              PasswordChangeEnum.ssid,
                              PasswordChangeEnum.wifi,
                            ],
                          ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Extracted from the old static `_createOptionLayout` helper.
/// As a StatelessWidget, Flutter's reconciliation engine can track its identity
/// across rebuilds and avoid unnecessary subtree work.
class _SelfCareCard extends StatelessWidget {
  final String heading;
  final String? subHeading;
  final String icon;
  final VoidCallback onTap;

  const _SelfCareCard({
    required this.heading,
    this.subHeading,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Design: 1px #EAEAEA border, radius 12, no shadow; 19 gap between cards.
    // The InkWell sits inside the card so the ripple draws on the card itself
    // (clipped to its corners) and the gap below doesn't react to taps.
    return Card(
      margin: const EdgeInsets.only(bottom: 19),
      color: Colors.white,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: AppColor.kinputFiledLightBorder),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  spacing: 16,
                  children: [
                    Container(
                      // Design: 53 circle, 10 padding → 24 icon.
                      width: 53.w,
                      height: 53.w,
                      padding: EdgeInsets.all(10.w),
                      decoration: ShapeDecoration(
                        color: AppColor.kPrimaryTint,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          icon,
                          colorFilter: ColorFilter.mode(
                            AppColor.kPrimaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            heading,
                            style: TextStyle(
                              color: AppColor.kTextSecondaryDark,
                              fontSize: 14.sp,
                              fontFamily: 'GeneralSans',
                              fontWeight: FontWeight.w600,
                              height: 1.50,
                            ),
                          ),
                          if (subHeading != null) ...[
                            SizedBox(height: 4.h),
                            Text(
                              subHeading!,
                              style: TextStyle(
                                color: AppColor.kBlack70,
                                fontSize: 12.sp,
                                fontFamily: 'GeneralSans',
                                fontWeight: FontWeight.w400,
                                height: 1.30,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColor.kMediumGrey,
                size: 16.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
