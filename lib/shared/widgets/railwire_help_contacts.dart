import 'package:flutter/material.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:url_launcher/url_launcher.dart';

/// RailWire support contacts. The old RailWire app had these in its code
/// (no API sends them), so they're kept here the same way.
class RailwireContacts {
  static const tollFreeDisplay = '1800 103 9139';
  static const tollFree = '18001039139';
  static const appellateEmail = 'appellate@railtelindia.com';
  static const appellatePhoneDisplay = '0124-4236085';
  static const appellatePhone = '01244236085';

  static Future<void> call(String number) => launchUrl(
    Uri(scheme: 'tel', path: number),
    mode: LaunchMode.externalApplication,
  );

  static Future<void> email(String address) => launchUrl(
    Uri(scheme: 'mailto', path: address),
    mode: LaunchMode.externalApplication,
  );
}

/// The Need Help sheet's escalation box for RailWire: the Appellate
/// Authority's email and phone, for when a ticket or the toll-free line
/// hasn't solved the problem. Each row opens the mail or phone app.
class RailwireAppellateContacts extends StatelessWidget {
  const RailwireAppellateContacts({super.key, this.onOpen});

  /// Called before the mail or phone app opens (e.g. to close the sheet).
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 8.w, 6.h),
      decoration: BoxDecoration(
        color: AppColor.kPrimary5,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.railwireStillNotResolved,
            style: TextStyle(
              fontFamily: 'GeneralSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.kTextSecondaryDark,
              height: 1.3,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            l10n.railwireAppellateHint,
            style: TextStyle(
              fontFamily: 'GeneralSans',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.kDarkBlue,
              height: 1.4,
            ),
          ),
          SizedBox(height: 4.h),
          _ContactRow(
            icon: Icons.email_outlined,
            value: RailwireContacts.appellateEmail,
            onTap: () {
              onOpen?.call();
              RailwireContacts.email(RailwireContacts.appellateEmail);
            },
          ),
          _ContactRow(
            icon: Icons.phone_outlined,
            value: RailwireContacts.appellatePhoneDisplay,
            onTap: () {
              onOpen?.call();
              RailwireContacts.call(RailwireContacts.appellatePhone);
            },
          ),
        ],
      ),
    );
  }
}

/// A full-width tappable row: icon, value and a chevron.
class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            Icon(icon, size: 18.w, color: AppColor.kPrimaryColor),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                  fontFamily: 'GeneralSans',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColor.kPrimaryColor,
                  height: 1.3,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20.w,
              color: AppColor.kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
