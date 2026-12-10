import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/first_login_password_cubit.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_text_button.dart';
import 'package:kfon_subscriber/shared/widgets/otp_input_field.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';

/// OTP step of the mandatory first-login password change (shown before the
/// new-password form, like the web portal). Needs a [FirstLoginPasswordCubit]
/// above it; the page closes it once the OTP is verified.
class PasswordChangeOtpSheet extends StatefulWidget {
  const PasswordChangeOtpSheet({super.key});

  @override
  State<PasswordChangeOtpSheet> createState() => _PasswordChangeOtpSheetState();
}

class _PasswordChangeOtpSheetState extends State<PasswordChangeOtpSheet> {
  static const _resendSeconds = 30;

  String _otp = '';
  int _otpWidgetKey = 0;
  int _remainingSeconds = _resendSeconds;
  Timer? _timer;

  static final _bodyStyle = TextStyle(
    fontFamily: 'GeneralSans',
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColor.kTextSecondaryDark,
  );

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _remainingSeconds = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        timer.cancel();
      }
    });
  }

  String get _timeLabel {
    final m = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  /// Shows only the last 4 digits (e.g. `XXXXXX1302`), like the login OTP
  /// screen. A number that already comes masked is left as it is.
  static String _maskMobile(String mobile) {
    final value = mobile.trim();
    if (!RegExp(r'^\+?\d+$').hasMatch(value) || value.length <= 4) {
      return value;
    }
    final visibleFrom = value.length - 4;
    return value.substring(0, visibleFrom).replaceAll(RegExp(r'\d'), 'X') +
        value.substring(visibleFrom);
  }

  void _onOtpChanged(String otp) => setState(() => _otp = otp);

  void _verify() {
    FocusScope.of(context).unfocus();
    context.read<FirstLoginPasswordCubit>().verifyOtp(_otp);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;

    return BlocConsumer<FirstLoginPasswordCubit, FirstLoginPasswordState>(
      listener: (context, state) {
        if (state.status == FirstLoginPasswordStatus.otpResent) {
          setState(() {
            _otp = '';
            _otpWidgetKey++;
          });
          _startTimer();
        }
      },
      builder: (context, state) {
        final isVerifying = state.status == FirstLoginPasswordStatus.verifying;
        final isResending = state.status == FirstLoginPasswordStatus.sendingOtp;
        final error =
            state.status == FirstLoginPasswordStatus.failure
                ? state.errorMessage
                : null;

        // Can't be dismissed: the OTP must be verified to continue.
        return PopScope(
          canPop: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20.w,
              8.h,
              20.w,
              24.h + MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.verifyOtp,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'GeneralSans',
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: AppColor.kTextSecondaryDark,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  l10n.weHaveSentOtpTo(_maskMobile(state.mobileNumber)),
                  textAlign: TextAlign.center,
                  style: _bodyStyle,
                ),
                SizedBox(height: 24.h),
                OtpInputField(
                  key: ValueKey(_otpWidgetKey),
                  length: 6,
                  onCompleted: _onOtpChanged,
                  onChanged: _onOtpChanged,
                ),
                if (error != null && error.isNotEmpty) ...[
                  SizedBox(height: 12.h),
                  Text(
                    error,
                    textAlign: TextAlign.center,
                    style: _bodyStyle.copyWith(
                      color: AppColor.kErrorRed,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
                SizedBox(height: 16.h),
                if (_remainingSeconds > 0)
                  Text(
                    _timeLabel,
                    textAlign: TextAlign.center,
                    style: _bodyStyle,
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${l10n.didntReceiveCode} ', style: _bodyStyle),
                      CommonTextButton(
                        label: l10n.resendOtp,
                        onPressed:
                            isResending || isVerifying
                                ? null
                                : () => context
                                    .read<FirstLoginPasswordCubit>()
                                    .sendOtp(isResend: true),
                        textStyle: _bodyStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColor.kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 24.h),
                PrimaryButton(
                  label: l10n.verifyNow,
                  borderRadius: 10,
                  height: 52.h,
                  isLoading: isVerifying,
                  onClicked: _otp.length == 6 && !isResending ? _verify : null,
                  textStyle: TextStyle(
                    fontSize: 14.sp,
                    fontFamily: 'GeneralSans',
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
