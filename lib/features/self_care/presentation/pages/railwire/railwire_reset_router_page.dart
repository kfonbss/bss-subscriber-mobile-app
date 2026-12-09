import 'package:flutter/material.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';

/// RailWire Self Care → How to reset router: the old app's guide, word for
/// word, laid out as cards.
class RailwireResetRouterPage extends StatelessWidget {
  const RailwireResetRouterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return CommonAppBar(
      title: l10n.railwireResetRouter,
      onBackPressed: () => Navigator.pop(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 32.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _GuideCard(
              children: [
                _Heading(l10n.railwireResetGuideTitle),
                SizedBox(height: 8.h),
                _Body(l10n.railwireResetGuideIntro),
              ],
            ),
            _GuideCard(
              children: [
                _SubHeading(l10n.railwireHardResetTitle),
                _Bullet(l10n.railwireHardResetPurpose),
                _Bullet(l10n.railwireHardResetSteps),
              ],
            ),
            _GuideCard(
              children: [
                _SubHeading(l10n.railwirePowerCycleTitle),
                _Bullet(l10n.railwirePowerCyclePurpose),
                _Bullet(l10n.railwirePowerCycleSteps),
              ],
            ),
            _GuideCard(
              children: [
                _SubHeading(l10n.railwireSoftResetTitle),
                _Bullet(l10n.railwireSoftResetPurpose),
                _Bullet(l10n.railwireSoftResetSteps),
              ],
            ),
            _GuideCard(
              children: [
                _Heading(l10n.railwireFactoryResetTitle),
                SizedBox(height: 8.h),
                _Body(l10n.railwireFactoryResetContent),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(12)),
        border: Border.fromBorderSide(
          BorderSide(color: AppColor.kinputFiledLightBorder),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      fontFamily: 'GeneralSans',
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: AppColor.kTextSecondaryDark,
      height: 1.3,
    ),
  );
}

class _SubHeading extends StatelessWidget {
  const _SubHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: Text(
      text,
      style: TextStyle(
        fontFamily: 'GeneralSans',
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColor.kPrimaryColor,
        height: 1.3,
      ),
    ),
  );
}

TextStyle get _bodyStyle => TextStyle(
  fontFamily: 'GeneralSans',
  fontSize: 13.sp,
  fontWeight: FontWeight.w400,
  color: AppColor.kDarkBlue,
  height: 1.55,
);

class _Body extends StatelessWidget {
  const _Body(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: _bodyStyle);
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 6.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•  ', style: _bodyStyle),
        Expanded(child: Text(text, style: _bodyStyle)),
      ],
    ),
  );
}
