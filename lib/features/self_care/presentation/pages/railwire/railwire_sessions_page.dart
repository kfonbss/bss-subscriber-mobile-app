import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/self_care/data/railwire_session_source.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/common_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/retry_widget.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';

/// RailWire Self Care → Clear your session: the old app's "Usage Session"
/// list from `showsession`, one card per session. The active session can be
/// ended (`endusersession`), as the old app allowed.
class RailwireSessionsPage extends StatefulWidget {
  const RailwireSessionsPage({
    super.key,
    this.source = const RailwireSessionSource(),
  });

  final RailwireSessionSource source;

  @override
  State<RailwireSessionsPage> createState() => _RailwireSessionsPageState();
}

class _RailwireSessionsPageState extends State<RailwireSessionsPage> {
  final _dialogUtil = DialogUtil();
  List<RailwireRadSession>? _sessions;
  String? _error;
  bool _ending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await widget.source.fetch();
    if (!mounted) return;
    setState(() {
      result.fold(
        (failure) {
          _error = failure.message;
          _sessions = null;
        },
        (sessions) {
          _error = null;
          _sessions = sessions;
        },
      );
    });
  }

  Future<void> _retry() async {
    setState(() {
      _error = null;
      _sessions = null;
    });
    await _load();
  }

  Future<void> _confirmEnd() async {
    final l10n = context.bssSubL10n;
    final confirmed = await showAppModalBottomSheet<bool>(
      context: context,
      builder: (sheetContext) => _EndSessionSheet(l10n: l10n),
    );
    if (confirmed == true) await _end();
  }

  Future<void> _end() async {
    setState(() => _ending = true);
    final result = await widget.source.endSession();
    if (!mounted) return;
    setState(() => _ending = false);
    result.fold(
      (failure) => _dialogUtil.showCustomSnackbar(
        context: context,
        content: failure.message,
        isError: true,
      ),
      (message) {
        if (message.isNotEmpty) {
          _dialogUtil.showCustomSnackbar(context: context, content: message);
        }
        _load();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return CommonAppBar(
      title: l10n.railwireUsageSession,
      onBackPressed: () => Navigator.pop(context),
      body: _buildBody(l10n),
    );
  }

  Widget _buildBody(BssSubLocalizations l10n) {
    if (_error != null) {
      return RetryWidget(errorMessage: _error!, onRetry: _retry);
    }
    final sessions = _sessions;
    if (sessions == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return RefreshIndicator(
      onRefresh: _load,
      child:
          sessions.isEmpty
              ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 120.h),
                  Center(
                    child: Text(
                      l10n.railwireNoSessions,
                      style: TextStyle(
                        fontFamily: 'GeneralSans',
                        fontSize: 14.sp,
                        color: AppColor.kDarkBlue,
                      ),
                    ),
                  ),
                ],
              )
              : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 32.h),
                itemCount: sessions.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder:
                    (context, index) => _SessionCard(
                      session: sessions[index],
                      ending: _ending,
                      onEnd: _confirmEnd,
                    ),
              ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({
    required this.session,
    required this.ending,
    required this.onEnd,
  });

  final RailwireRadSession session;
  final bool ending;
  final VoidCallback onEnd;

  static final _dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  static String _date(DateTime? date) =>
      date == null ? '—' : _dateFormat.format(date);

  static String _mb(double mb) => '${mb.toStringAsFixed(2)} MB';

  static String _orDash(String value) => value.isEmpty ? '—' : value;

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.fromBorderSide(
          BorderSide(
            color:
                session.isActive
                    ? AppColor.kActiveGreen
                    : AppColor.kinputFiledLightBorder,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _date(session.start),
                  style: TextStyle(
                    fontFamily: 'GeneralSans',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.kTextSecondaryDark,
                    height: 1.3,
                  ),
                ),
              ),
              if (session.isActive)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColor.kActiveGreen10,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Text(
                    l10n.railwireSessionActive,
                    style: TextStyle(
                      fontFamily: 'GeneralSans',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColor.kActiveGreen,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: _UsageTile(
                  icon: Icons.arrow_upward_rounded,
                  label: l10n.railwireSessionUpload,
                  value: _mb(session.uploadMb),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _UsageTile(
                  icon: Icons.arrow_downward_rounded,
                  label: l10n.railwireSessionDownload,
                  value: _mb(session.downloadMb),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          _DetailRow(l10n.railwireSessionStartTime, _date(session.start)),
          _DetailRow(
            l10n.railwireSessionEndTime,
            session.isActive ? l10n.railwireSessionActive : _date(session.end),
          ),
          _DetailRow(l10n.railwireSessionMac, _orDash(session.mac)),
          _DetailRow(l10n.railwireSessionFramedIp, _orDash(session.framedIp)),
          _DetailRow(
            l10n.railwireSessionFramedIpv6,
            _orDash(session.framedIpv6),
          ),
          _DetailRow(
            l10n.railwireSessionFramedIpv6Delegated,
            _orDash(session.framedIpv6Delegated),
          ),
          _DetailRow(l10n.railwireSessionId, _orDash(session.sessionId)),
          _DetailRow(l10n.railwireSessionNasIp, _orDash(session.nasIp)),
          _DetailRow(l10n.railwireSessionNasPort, _orDash(session.nasPort)),
          if (session.isActive) ...[
            SizedBox(height: 12.h),
            PrimaryButton(
              label: l10n.railwireEndSession,
              isLoading: ending,
              borderRadius: 10,
              height: 48.h,
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.3,
                fontFamily: 'GeneralSans',
              ),
              onClicked: ending ? null : onEnd,
            ),
          ],
        ],
      ),
    );
  }
}

class _UsageTile extends StatelessWidget {
  const _UsageTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColor.kPrimary5,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.w, color: AppColor.kPrimaryColor),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'GeneralSans',
                    fontSize: 11.sp,
                    color: AppColor.kDarkBlue,
                    height: 1.3,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'GeneralSans',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.kTextSecondaryDark,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140.w,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'GeneralSans',
                fontSize: 12.sp,
                color: AppColor.kDarkBlue,
                height: 1.4,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontFamily: 'GeneralSans',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: AppColor.kTextSecondaryDark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Asks before ending the session; pops true to end it.
class _EndSessionSheet extends StatelessWidget {
  const _EndSessionSheet({required this.l10n});

  final BssSubLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    const buttonText = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.3,
      fontFamily: 'GeneralSans',
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.railwireEndSessionConfirmTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'GeneralSans',
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.kTextSecondaryDark,
              height: 1.3,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            l10n.railwireEndSessionConfirmBody,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'GeneralSans',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.kDarkBlue,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: l10n.cancel,
                  borderRadius: 10,
                  height: 52.h,
                  backgroundColor: Colors.white,
                  borderColor: AppColor.kPrimaryColor,
                  foregroundColor: AppColor.kPrimaryColor,
                  textStyle: buttonText.copyWith(color: AppColor.kPrimaryColor),
                  onClicked: () => Navigator.pop(context, false),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: PrimaryButton(
                  label: l10n.railwireEndSession,
                  isLoading: false,
                  borderRadius: 10,
                  height: 52.h,
                  textStyle: buttonText,
                  onClicked: () => Navigator.pop(context, true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
